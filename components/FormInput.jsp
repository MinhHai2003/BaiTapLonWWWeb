<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%--
    FormInput Component
    Sử dụng: <jsp:include page="/components/FormInput.jsp" />
    Parameters:
        - label: Label text (required)
        - name: Input name attribute (required)
        - type: Input type (default: text)
        - value: Input value
        - placeholder: Placeholder text
        - required: Boolean (default: false)
        - error: Error message
--%>

<div class="mb-4">
    <!-- Label -->
    <label for="${param.name}" class="block text-sm font-medium text-gray-900 mb-2">
        ${param.label}
        <c:if test="${param.required == 'true'}">
            <span class="text-red-500">*</span>
        </c:if>
    </label>

    <!-- Input Field -->
    <c:choose>
        <c:when test="${param.type == 'textarea'}">
            <textarea
                id="${param.name}"
                name="${param.name}"
                rows="${not empty param.rows ? param.rows : 4}"
                placeholder="${param.placeholder}"
                ${param.required == 'true' ? 'required' : ''}
                class="w-full px-3 py-2 border ${not empty param.error ? 'border-red-300' : 'border-gray-300'} rounded-md focus:outline-none focus:ring-2 ${not empty param.error ? 'focus:ring-red-500' : 'focus:ring-blue-500'} resize-vertical"
            >${param.value}</textarea>
        </c:when>

        <c:when test="${param.type == 'select'}">
            <select
                id="${param.name}"
                name="${param.name}"
                ${param.required == 'true' ? 'required' : ''}
                class="w-full px-3 py-2 border ${not empty param.error ? 'border-red-300' : 'border-gray-300'} rounded-md focus:outline-none focus:ring-2 ${not empty param.error ? 'focus:ring-red-500' : 'focus:ring-blue-500'}"
            >
                <option value="">${not empty param.placeholder ? param.placeholder : 'Chọn một lựa chọn'}</option>
                <!-- Options should be added by parent page -->
            </select>
        </c:when>

        <c:otherwise>
            <input
                type="${not empty param.type ? param.type : 'text'}"
                id="${param.name}"
                name="${param.name}"
                value="${param.value}"
                placeholder="${param.placeholder}"
                ${param.required == 'true' ? 'required' : ''}
                ${param.type == 'email' ? 'pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\\.[a-z]{2,}$"' : ''}
                ${param.min != null ? 'min="'.concat(param.min).concat('"') : ''}
                ${param.max != null ? 'max="'.concat(param.max).concat('"') : ''}
                ${param.step != null ? 'step="'.concat(param.step).concat('"') : ''}
                class="w-full px-3 py-2 border ${not empty param.error ? 'border-red-300' : 'border-gray-300'} rounded-md focus:outline-none focus:ring-2 ${not empty param.error ? 'focus:ring-red-500' : 'focus:ring-blue-500'}"
            />
        </c:otherwise>
    </c:choose>

    <!-- Error Message -->
    <c:if test="${not empty param.error}">
        <p class="mt-1 text-sm text-red-600">${param.error}</p>
    </c:if>

    <!-- Help Text -->
    <c:if test="${not empty param.helpText}">
        <p class="mt-1 text-sm text-gray-500">${param.helpText}</p>
    </c:if>
</div>
