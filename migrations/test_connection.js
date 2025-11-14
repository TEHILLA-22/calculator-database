import pkg from 'pg';
const { Pool } = pkg;

const pool = new Pool({
  user: 'trader',
  host: 'localhost',
  database: 'trading_calculator',
  password: 'password123',
  port: 5432,
});

async function testConnection() {
  try {
    const client = await pool.connect();
    console.log('✅ Database connected successfully!');
    
    // Test query
    const result = await client.query('SELECT NOW() as current_time');
    console.log('✅ Current database time:', result.rows[0].current_time);
    
    // Check tables
    const tables = await client.query(`
      SELECT table_name 
      FROM information_schema.tables 
      WHERE table_schema = 'public'
      ORDER BY table_name
    `);
    
    console.log('✅ Available tables:');
    tables.rows.forEach(table => {
      console.log('   -', table.table_name);
    });
    
    client.release();
    await pool.end();
  } catch (error) {
    console.error('❌ Database connection failed:', error.message);
  }
}

testConnection();