import React, { useEffect, useState } from "react";
import "./App.css";

const emptyEmployee = {
  first_name: "",
  last_name: "",
  email: "",
  department: "",
  designation: "",
  salary: "",
  joining_date: "",
};

export default function App() {
  const [employees, setEmployees] = useState([]);
  const [form, setForm] = useState(emptyEmployee);
  const [editingId, setEditingId] = useState(null);
  const [message, setMessage] = useState("");
  const [loading, setLoading] = useState(true);

  async function loadEmployees() {
    try {
      const response = await fetch("/api/employees/");
      if (!response.ok) throw new Error("Unable to load employees");
      setEmployees(await response.json());
    } catch (error) {
      setMessage(error.message);
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    loadEmployees();
  }, []);

  function handleChange(event) {
    setForm((current) => ({ ...current, [event.target.name]: event.target.value }));
  }

  async function handleSubmit(event) {
    event.preventDefault();
    setMessage("");
    const payload = { ...form, salary: Number(form.salary) };
    const url = editingId ? `/api/employees/${editingId}` : "/api/employees/";

    try {
      const response = await fetch(url, {
        method: editingId ? "PUT" : "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      const result = await response.json();
      if (!response.ok) throw new Error(result.detail || "Unable to save employee");
      setForm(emptyEmployee);
      setEditingId(null);
      setMessage("Employee saved successfully.");
      await loadEmployees();
    } catch (error) {
      setMessage(error.message);
    }
  }

  function editEmployee(employee) {
    setEditingId(employee.id);
    setForm({
      ...employee,
      salary: String(employee.salary),
    });
    setMessage("");
  }

  async function deleteEmployee(id) {
    if (!window.confirm("Delete this employee?")) return;
    try {
      const response = await fetch(`/api/employees/${id}`, { method: "DELETE" });
      const result = await response.json();
      if (!response.ok) throw new Error(result.detail || "Unable to delete employee");
      setMessage("Employee deleted successfully.");
      await loadEmployees();
    } catch (error) {
      setMessage(error.message);
    }
  }

  function cancelEdit() {
    setEditingId(null);
    setForm(emptyEmployee);
  }

  return (
    <main className="container">
      <header className="page-header">
        <div>
          <p className="eyebrow">PEOPLE OPERATIONS</p>
          <h1>Employee Management</h1>
          <p className="subtitle">Manage your organization's employee records.</p>
        </div>
        <span className="count">{employees.length} employees</span>
      </header>

      <section className="panel">
        <h2>{editingId ? "Update employee" : "Add employee"}</h2>
        <form onSubmit={handleSubmit}>
          <div className="form-grid">
            <label>First name<input name="first_name" value={form.first_name} onChange={handleChange} maxLength="100" required /></label>
            <label>Last name<input name="last_name" value={form.last_name} onChange={handleChange} maxLength="100" required /></label>
            <label>Email<input name="email" type="email" value={form.email} onChange={handleChange} maxLength="255" required /></label>
            <label>Department<input name="department" value={form.department} onChange={handleChange} maxLength="100" required /></label>
            <label>Designation<input name="designation" value={form.designation} onChange={handleChange} maxLength="100" required /></label>
            <label>Salary<input name="salary" type="number" min="0.01" step="0.01" value={form.salary} onChange={handleChange} required /></label>
            <label>Joining date<input name="joining_date" type="date" value={form.joining_date} onChange={handleChange} required /></label>
          </div>
          <div className="actions">
            <button type="submit">{editingId ? "Save changes" : "Add employee"}</button>
            {editingId && <button type="button" className="button-muted" onClick={cancelEdit}>Cancel</button>}
          </div>
        </form>
      </section>

      {message && <p className="message" role="status">{message}</p>}

      <section className="panel">
        <div className="section-heading">
          <h2>Employees</h2>
          <button className="button-muted" onClick={loadEmployees}>Refresh</button>
        </div>
        {loading ? <p>Loading employees...</p> : (
          <div className="table-wrap">
            <table>
              <thead><tr><th>Name</th><th>Email</th><th>Department</th><th>Designation</th><th>Salary</th><th>Joining date</th><th>Actions</th></tr></thead>
              <tbody>
                {employees.map((employee) => (
                  <tr key={employee.id}>
                    <td>{employee.first_name} {employee.last_name}</td>
                    <td>{employee.email}</td>
                    <td>{employee.department}</td>
                    <td>{employee.designation}</td>
                    <td>{Number(employee.salary).toLocaleString()}</td>
                    <td>{employee.joining_date}</td>
                    <td className="row-actions">
                      <button className="button-muted" onClick={() => editEmployee(employee)}>Edit</button>
                      <button className="button-danger" onClick={() => deleteEmployee(employee.id)}>Delete</button>
                    </td>
                  </tr>
                ))}
                {employees.length === 0 && <tr><td colSpan="7" className="empty">No employees found. Add your first employee above.</td></tr>}
              </tbody>
            </table>
          </div>
        )}
      </section>
      <footer>Employee Management · DevSecOps demonstration application</footer>
    </main>
  );
}
