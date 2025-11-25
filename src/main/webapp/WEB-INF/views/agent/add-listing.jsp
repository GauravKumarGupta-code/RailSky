<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Add Listing - RailSky</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    </head>

    <body>
        <jsp:include page="/WEB-INF/views/common/navbar.jsp" />

        <div class="container">
            <h1>Add New Listing</h1>

            <form action="${pageContext.request.contextPath}/agent/create-listing" method="post" class="form-card">
                <div class="form-group">
                    <label>Type</label>
                    <select name="type" required>
                        <option value="FLIGHT">Flight</option>
                        <option value="TRAIN">Train</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Source</label>
                    <input type="text" name="source" required>
                </div>

                <div class="form-group">
                    <label>Destination</label>
                    <input type="text" name="destination" required>
                </div>

                <div class="form-group">
                    <label>Departure Time</label>
                    <input type="datetime-local" name="departureTime" required>
                </div>

                <div class="form-group">
                    <label>Arrival Time</label>
                    <input type="datetime-local" name="arrivalTime" required>
                </div>

                <div class="form-group">
                    <label>Operator</label>
                    <input type="text" name="operator" required>
                </div>

                <div class="form-group">
                    <label>Price</label>
                    <input type="number" step="0.01" name="price" required>
                </div>

                <button type="submit" class="btn">Submit Listing</button>
            </form>
        </div>
    </body>

    </html>