// Example: For status page, populate table with dummy data
document.addEventListener("DOMContentLoaded", () => {
    if(document.getElementById("statusTable")){
        const tbody = document.querySelector("#statusTable tbody");
        const complaints = [
            {id:1, complaint:"Garbage not collected", status:"Pending", date:"2025-12-13"},
            {id:2, complaint:"Overflowing dustbin", status:"Resolved", date:"2025-12-12"}
        ];
        complaints.forEach(c => {
            const row = document.createElement("tr");
            row.innerHTML = `<td>${c.id}</td><td>${c.complaint}</td><td>${c.status}</td><td>${c.date}</td>`;
            tbody.appendChild(row);
        });
    }

    if(document.getElementById("adminTable")){
        const tbody = document.querySelector("#adminTable tbody");
        const complaints = [
            {id:1, user:"John Doe", complaint:"Garbage not collected", status:"Pending"},
            {id:2, user:"Alice", complaint:"Overflowing dustbin", status:"Resolved"}
        ];
        complaints.forEach(c => {
            const row = document.createElement("tr");
            row.innerHTML = `<td>${c.id}</td><td>${c.user}</td><td>${c.complaint}</td><td>${c.status}</td>
            <td>
                <select>
                    <option value="Pending" ${c.status=="Pending"?"selected":""}>Pending</option>
                    <option value="Assigned" ${c.status=="Assigned"?"selected":""}>Assigned</option>
                    <option value="Resolved" ${c.status=="Resolved"?"selected":""}>Resolved</option>
                </select>
                <button>Update</button>
            </td>`;
            tbody.appendChild(row);
        });
    }
});
