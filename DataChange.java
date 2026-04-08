

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class DataChange
 */
@WebServlet("/DataChange")
public class DataChange extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DataChange() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	response.setContentType("text/html"); 
	PrintWriter out=response.getWriter();
	out.println("<html><head><title>ChangeDate</title><body><table><tr>");
	out.println("<td><form action='bgchange.jsp'><button>Change For Bagan</button></from></td><td><button>Change For Hpa-an</button></td><tr>");
	out.println("<tr><td><button>Change For Mandalay</button></td><td><button>Change For Ngapli</button></td><tr></tr>");
	out.println("<tr><td><button>Change For Pyin-Oo-Lwin</button></td><td><button>Change For Taunggyi</button></td><tr></tr>");
	out.println("</table></body></html>");
				
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
