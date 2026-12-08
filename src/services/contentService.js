const { pool } = require("../config/db");

const CONTENT_FIELDS = [
  "title",
  "type",
  "synopsis",
  "poster_url",
  "banner_url",
  "duration_minutes",
  "total_episodes",
  "release_year",
  "age_rating",
  "is_premium",
  "is_top10",
  "is_new_release",
];

async function getAllContents(type) {
  let query = "SELECT * FROM contents";
  const params = [];

  if (type) {
    query += " WHERE type = ?";
    params.push(type);
  }

  query += " ORDER BY created_at DESC";

  const [rows] = await pool.query(query, params);
  return rows;
}

async function getContentById(id) {
  const [rows] = await pool.query("SELECT * FROM contents WHERE id = ?", [id]);
  return rows[0] || null;
}

async function createContent(payload) {
  const fields = [];
  const values = [];

  for (const field of CONTENT_FIELDS) {
    if (payload[field] !== undefined) {
      fields.push(field);
      values.push(payload[field]);
    }
  }

  const [result] = await pool.query(
    `INSERT INTO contents (${fields.join(", ")})
     VALUES (${fields.map(() => "?").join(", ")})`,
    values,
  );

  return result.insertId;
}

async function updateContent(id, payload) {
  const fields = [];
  const values = [];

  for (const field of CONTENT_FIELDS) {
    if (payload[field] !== undefined) {
      fields.push(`${field} = ?`);
      values.push(payload[field]);
    }
  }

  if (fields.length === 0) {
    return null;
  }

  values.push(id);

  const [result] = await pool.query(
    `UPDATE contents SET ${fields.join(", ")} WHERE id = ?`,
    values,
  );

  return result.affectedRows > 0;
}

async function deleteContent(id) {
  const [result] = await pool.query("DELETE FROM contents WHERE id = ?", [id]);
  return result.affectedRows > 0;
}

module.exports = {
  getAllContents,
  getContentById,
  createContent,
  updateContent,
  deleteContent,
};
