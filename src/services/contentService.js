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

const SORTABLE_COLUMNS = [
  "title",
  "release_year",
  "created_at",
  "duration_minutes",
];

async function getAllContents(queryParams = {}) {
  const { type, is_premium, search, q, sortBy, order } = queryParams;
  const searchTerm = search || q;

  let query = "SELECT * FROM contents";
  const params = [];
  const conditions = [];

  if (type) {
    conditions.push("type = ?");
    params.push(type);
  }

  if (is_premium !== undefined && is_premium !== "") {
    conditions.push("is_premium = ?");
    params.push(is_premium);
  }

  if (searchTerm) {
    const escaped = String(searchTerm)
      .replace(/\\/g, "\\\\")
      .replace(/%/g, "\\%")
      .replace(/_/g, "\\_");
    conditions.push("title LIKE ?");
    params.push(`%${escaped}%`);
  }

  if (conditions.length > 0) {
    query += " WHERE " + conditions.join(" AND ");
  }

  const safeSortBy = SORTABLE_COLUMNS.includes(sortBy) ? sortBy : "created_at";
  const safeOrder = String(order).toUpperCase() === "ASC" ? "ASC" : "DESC";
  query += ` ORDER BY ${safeSortBy} ${safeOrder}`;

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
