package FileUploading;

import java.io.FileOutputStream;
import java.io.IOException;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.commons.CommonsMultipartFile;

@Controller
public class fileUploadController {
	
	@RequestMapping("/fileform")
	public String showUploadForm()
	{
		return"fileform";
	}
	
	@RequestMapping(path="/uploadimage",method = RequestMethod.POST)
	public String fileupload(@RequestParam("profile")CommonsMultipartFile file,HttpSession s,Model m) throws IOException
	{
		System.out.println("file upload ");
		System.out.println(file.getSize());
		System.out.println(file.getContentType());
		System.out.println(file.getName());
		System.out.println(file.getOriginalFilename());
		System.out.println(file.getStorageDescription());
		 try {
	     byte[] data =	file.getBytes();
	     
	     String path=s.getServletContext().getRealPath("/")+file.getOriginalFilename();
	     System.out.println(path);
	     FileOutputStream fos= new FileOutputStream(path);
	     fos.write(data);
	     fos.close();
	     System.out.println("file uploaded");
	     m.addAttribute("msg","Uploaded Sucessfully");
	     m.addAttribute("filename",file.getOriginalFilename());
	    
		   } catch (IOException e) {
		        e.printStackTrace();
		        m.addAttribute("msg","uploading error");
		    }
	     
		return"filesuccess";
	}

}
