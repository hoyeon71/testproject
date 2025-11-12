
<%@page import="com.google.gson.Gson"%>
<%@page import="com.google.gson.JsonObject"%>
<%@page import="com.google.gson.JsonArray"%>
<%@page import="com.google.gson.JsonParser"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="com.ghayoun.common.util.CommonUtil"%>
<%@page import="java.io.BufferedReader"%>
<%@page import="java.io.File"%>
<%@page import="java.io.FileReader"%>
<%
	/* JSONParser parser = new JSONParser();
	Object obj = parser.parse(new FileReader("D:/project/EZJOBS/workspace/EZRA_BNK/doc/CRON_MIG_JSON.out"));
	JSONObject jo = (JSONObject) obj; 
	out.println("obj : " + obj);
	*/
	String cronTabFilePath = CommonUtil.getMessage("CRON.TAB.FILE.PATH");
	
	Gson gson = new Gson();
	JsonParser parser = new JsonParser();
	JsonArray jsonArr1 = new JsonArray();
	JsonObject jsonObject = new JsonObject();
	String json;
	File file = new File(cronTabFilePath);
	
	List<Map<String, Object>> itemList = new ArrayList<Map<String, Object>>();
	Map<String, Object> jMap = new HashMap<String, Object>();
	if(file.exists()) { 
		BufferedReader inFile = new BufferedReader(new FileReader(file)); 
		String sLine = null; 
		while( (sLine = inFile.readLine()) != null ) {
			//sLine = sLine.replaceAll("\'", "\"");	
			jsonArr1.add(sLine);
		}
		
		
		
		if(jsonArr1 != null){
			int jsonSize = jsonArr1.size();
			for(int ji=0; ji<jsonSize; ji++){
				
				jMap = (Map) gson.fromJson(jsonArr1.get(ji).getAsString(), jMap.getClass());
				itemList.add(jMap);
			}
		}
		
	 	for(Map<String, Object> itemMap : itemList){
	 		for(Map.Entry<String, Object> itmeEntry : itemMap.entrySet()){
	 			out.println("key : " + itmeEntry.getKey().toString()+"\n");
	 			out.println("value : " + itmeEntry.getValue().toString()+"\n");
	 		}
        }
	}




%>