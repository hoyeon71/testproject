package com.ghayoun.works.service;

import java.io.*;
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.ghayoun.my.MyInfo;
import com.ghayoun.works.domain.*;
import com.ghayoun.common.util.*;
import com.ghayoun.works.repository.*;

public class AdminServiceImpl implements AdminService {

	protected final Logger logger = LoggerFactory.getLogger(getClass());

	private WorksDao worksDao;

	public void setWorksDao(WorksDao worksDao) {
		this.worksDao = worksDao;
	}

	private WorksPrcDao worksPrcDao;

	public void setWorksPrcDao(WorksPrcDao worksPrcDao) {
		this.worksPrcDao = worksPrcDao;
	}

	// procedure

	public synchronized Map dPrcDept(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			if ("ins".equals(map.get("flag")) || map.get("dept_cd").getClass().equals(String.class)) {
				rMap = worksPrcDao.dPrcDept(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			} else {
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();

				String dept_cds[] = (String[]) map.get("dept_cd");
				for (int i = 0; i < dept_cds.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}

					rMap = worksPrcDao.dPrcDept(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public synchronized Map dPrcGroup(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
//			if("ins".equals(map.get("flag")) || map.get("group_cd").getClass().equals(String.class)){
			if ("ins".equals(map.get("flag"))) {
				rMap = worksPrcDao.dPrcGroup(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			} else if ("add_server".equals(map.get("flag")) || "del_server".equals(map.get("flag"))) {
				Map<String, String> reMap = new HashMap<String, String>();

				String agent_name[] = CommonUtil.isNull(map.get("agent_name")).split(",");
				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				for (int i = 0; i < agent_name.length; i++) {

					reMap.put("agent_name", agent_name[i]);
					reMap.put("group_cd", CommonUtil.isNull(map.get("group_cd")));
					reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
					reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));

					rMap = worksPrcDao.dPrcGroup(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			} else if ("add_agent_owner".equals(map.get("flag"))) {
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				System.out.println(map);

				reMap.put("owner", CommonUtil.isNull(map.get("owner")));
				reMap.put("agent_name", CommonUtil.isNull(map.get("agent_name")));
				reMap.put("group_cd", CommonUtil.isNull(map.get("group_cd")));
				reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
				reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));

				rMap = worksPrcDao.dPrcGroup(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			} else if ("add_user_agent_owner".equals(map.get("flag"))) {
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				System.out.println(map);

				reMap.put("owner", CommonUtil.isNull(map.get("owner")));
				reMap.put("agent_name", CommonUtil.isNull(map.get("agent_name")));
				reMap.put("user_cd", CommonUtil.isNull(map.get("user_cd")));
				reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
				reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));

				rMap = worksPrcDao.dPrcGroup(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);

			} else if ("del".equals(map.get("flag"))) {
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				System.out.println(map);

				reMap.put("group_cd", CommonUtil.isNull(map.get("del_group_cd")));

				rMap = worksPrcDao.dPrcGroup(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
				
			}else {
				
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();

				String group_cds[] = (String[]) map.get("group_cd");
				
				System.out.println("group_cds.length : " + group_cds.length);
				
				for (int i = 0; i < group_cds.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}

					rMap = worksPrcDao.dPrcGroup(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}
			 

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public synchronized Map dPrcDuty(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			if ("ins".equals(map.get("flag")) || map.get("duty_cd").getClass().equals(String.class)) {
				rMap = worksPrcDao.dPrcDuty(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			} else {
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();

				String duty_cds[] = (String[]) map.get("duty_cd");
				for (int i = 0; i < duty_cds.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}

					rMap = worksPrcDao.dPrcDuty(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public synchronized Map dPrcCustomCode(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			//[업무설정] 작업서버 Job Owners 편집
			if("udt_owner".equals(map.get("flag"))) {
				
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				reMap.put("owner", CommonUtil.isNull(map.get("owner")));
				reMap.put("hostname", CommonUtil.isNull(map.get("hostname")));

				rMap = worksPrcDao.dPrcCustomCode(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			}else if (("ins".equals(map.get("flag")) || "udt_cd".equals(map.get("flag")))|| map.get("c_cd").getClass().equals(String.class)) {
					rMap = worksPrcDao.dPrcCustomCode(map);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
			}else {
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();
				String c_cds[] = (String[]) map.get("c_cd");
				for (int i = 0; i < c_cds.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}
					rMap = worksPrcDao.dPrcCustomCode(reMap);  
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}
	
	public synchronized Map dPrcCustomCode_com_svr(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			//[업무설정] 작업서버 비교서버 편집
			if("udt_com_svr".equals(map.get("flag"))) {
				
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));

				reMap.put("c_etc_8", CommonUtil.isNull(map.get("com_svr")));
				reMap.put("hostname", CommonUtil.isNull(map.get("hostname")));

				rMap = worksPrcDao.dPrcCustomCode(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			}else if ("ins".equals(map.get("flag")) || map.get("c_cd").getClass().equals(String.class)) {
					rMap = worksPrcDao.dPrcCustomCode(map);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
			}else {
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();
				String c_cds[] = (String[]) map.get("c_cd");
				for (int i = 0; i < c_cds.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}
					rMap = worksPrcDao.dPrcCustomCode(reMap);  
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public Map getExcelCustomCodeList(Map map) throws Exception {
		String c_gb = CommonUtil.isNull(map.get("c_gb"));

		Map rMap = new HashMap();
		String r_code = "";

		File f = null;
		String file_path = "";
		String file_nm = "";
		try {
			MultipartHttpServletRequest multi = (MultipartHttpServletRequest) map.get("MREQUEST");

			Iterator fileNameIterator = multi.getFileNames();
			while (fileNameIterator.hasNext()) {

				List<MultipartFile> multiFiles = multi.getFiles((String) fileNameIterator.next());

				for (int i = 0; multiFiles != null && i < multiFiles.size(); i++) {
					MultipartFile multiFile = multiFiles.get(i);

					if (!multiFile.isEmpty()) {

						file_path = CommonUtil.getDefaultFilePathTmp();
						file_nm = System.currentTimeMillis() + "."
								+ CommonUtil.getFileKb(multiFile.getOriginalFilename());

						if (!FileUpload.uploadFormFile(multiFile, file_path, file_nm)) {
							throw new Exception("FileUpload.uploadFormFile");
						}
					}
				}
			}

			ExcelUtil eu = new ExcelUtil();
			ArrayList<String[]> exList = eu.getExcelRead(file_path, file_nm);

			String sEx = "c_cd,c_nm";
			if ("CMD_NODE".equals(c_gb))
				sEx += ",c_etc_1,c_etc_2,c_etc_3,c_etc_4,c_etc_5,c_etc_6,c_etc_7,c_etc_91,c_etc_92,c_etc_9,c_etc_8";
			sEx += ",sort";

			String[] aEx = sEx.split(",");

			List<Map> mExList = new ArrayList<Map>();
			for (int i = 1; null != exList && i < exList.size(); i++) {

				String[] items = exList.get(i);
				if (null != items && 0 < items.length) {
					Map<String, String> mTmp = new HashMap<String, String>();
					for (int j = 0; j < items.length && j < aEx.length; j++) {
						String sTmp = CommonUtil.isNull(items[j]);

						mTmp.put(aEx[j], sTmp);
					}

					if ("".equals(mTmp.get("c_cd")))
						break;
					mExList.add(mTmp);
				}

			}

			rMap.put("r_code", "1");
			rMap.put("r_msgcode", "DEBUG.01");
			rMap.put("mExList", mExList);

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		} finally {
			try {
				new File(file_path, file_nm).delete();
			} catch (Exception e) {
			}
			;
		}

		return rMap;
	}

	public synchronized Map dPrcCalDate(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		String flag = CommonUtil.isNull(map.get("flag"));
		String cal_cd = CommonUtil.isNull(map.get("cal_cd"));
		try {
			rMap = worksPrcDao.dPrcCalDate(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if (!"1".equals(r_code))
				throw new DefaultServiceException(rMap);

			Map pMap = new HashMap();
			if ("i".equals(flag)) {
				pMap.put("s_m_cal_cd", cal_cd);
				List<CommonBean> exList = worksDao.dGetCalExList(pMap);
				if (exList.size() > 0) {
					String cur_year = CommonUtil.getCurDate("Y");
					Map<String, String> mCal = new HashMap<String, String>();

					for (int i = 0; i < exList.size(); i++) {
						String _cal_cd = CommonUtil.isNull(exList.get(i).getCal_cd());
						String cal_month = CommonUtil.isNull(exList.get(i).getCal_month());
						String cal_week = CommonUtil.isNull(exList.get(i).getCal_week());
						String cal_day = CommonUtil.isNull(exList.get(i).getCal_day());

						map.put("cal_cd", _cal_cd);

						boolean bChk = false;
						for (int n = 0; n < 2; n++) {
							String year = (Integer.parseInt(cur_year) + n) + "";

							pMap.clear();
							pMap.put("s_cal_cd", cal_cd);
							pMap.put("s_year", year);
							List<CommonBean> calDateList = worksDao.dGetCalDateList(pMap);

							if (calDateList.size() > 0) {
								mCal.clear();
								CommonUtil.toExCalYmds(mCal, calDateList, cal_month, cal_week, cal_day);

								if (!bChk) {
									map.put("flag", "i");
									map.put("cal_y", year);
									map.put("cal_ymds", mCal.get("cal_ymds"));
									rMap = worksPrcDao.dPrcCalDate(map);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if (!"1".equals(r_code))
										throw new DefaultServiceException(rMap);
								}

								if ("Y".equals(CommonUtil.isNull(mCal.get("pre_year_yn")))) {
									String _year = (Integer.parseInt(year) - 1) + "";
									pMap.put("s_year", _year);
									List<CommonBean> _calDateList = worksDao.dGetCalDateList(pMap);
									if (_calDateList.size() > 0) {
										map.put("flag", "a");
										map.put("cal_y", _year);
										map.put("cal_ymds", _calDateList.get(_calDateList.size() - 1).getCal_ymd());
										rMap = worksPrcDao.dPrcCalDate(map);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if (!"1".equals(r_code))
											throw new DefaultServiceException(rMap);
									}
								}
								if ("Y".equals(CommonUtil.isNull(mCal.get("next_year_yn")))) {
									String _year = (Integer.parseInt(year) + 1) + "";
									pMap.put("s_year", _year);
									List<CommonBean> _calDateList = worksDao.dGetCalDateList(pMap);
									if (_calDateList.size() > 0) {
										mCal.clear();
										CommonUtil.toExCalYmds(mCal, _calDateList, cal_month, cal_week, cal_day);

										map.put("flag", "i");
										map.put("cal_y", _year);
										map.put("cal_ymds", mCal.get("cal_ymds"));
										rMap = worksPrcDao.dPrcCalDate(map);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if (!"1".equals(r_code))
											throw new DefaultServiceException(rMap);

										map.put("flag", "a");
										map.put("cal_y", _year);
										map.put("cal_ymds", _calDateList.get(0).getCal_ymd());
										rMap = worksPrcDao.dPrcCalDate(map);
										r_code = CommonUtil.isNull(rMap.get("r_code"));
										if (!"1".equals(r_code))
											throw new DefaultServiceException(rMap);

										bChk = true;
									}
								}
							}

						}
					}
				}

			} else if ("e".equals(flag)) {
				pMap.put("s_cal_cd", cal_cd);
				List<CommonBean> exList = worksDao.dGetCalExList(pMap);
				if (exList.size() > 0) {
					String m_cal_cd = CommonUtil.isNull(exList.get(0).getM_cal_cd());
					String cal_month = CommonUtil.isNull(exList.get(0).getCal_month());
					String cal_week = CommonUtil.isNull(exList.get(0).getCal_week());
					String cal_day = CommonUtil.isNull(exList.get(0).getCal_day());

					map.put("cal_cd", cal_cd);

					String cur_year = CommonUtil.getCurDate("Y");
					Map<String, String> mCal = new HashMap<String, String>();

					boolean bChk = false;
					for (int n = 0; n < 2; n++) {
						String year = (Integer.parseInt(cur_year) + n) + "";

						pMap.clear();
						pMap.put("s_cal_cd", m_cal_cd);
						pMap.put("s_year", year);
						List<CommonBean> calDateList = worksDao.dGetCalDateList(pMap);
						if (calDateList.size() > 0) {
							mCal.clear();
							CommonUtil.toExCalYmds(mCal, calDateList, cal_month, cal_week, cal_day);

							if (!bChk) {
								map.put("flag", "i");
								map.put("cal_y", year);
								map.put("cal_ymds", mCal.get("cal_ymds"));
								rMap = worksPrcDao.dPrcCalDate(map);
								r_code = CommonUtil.isNull(rMap.get("r_code"));
								if (!"1".equals(r_code))
									throw new DefaultServiceException(rMap);
							}

							if ("Y".equals(CommonUtil.isNull(mCal.get("pre_year_yn")))) {
								String _year = (Integer.parseInt(year) - 1) + "";
								pMap.put("s_year", _year);
								List<CommonBean> _calDateList = worksDao.dGetCalDateList(pMap);
								if (_calDateList.size() > 0) {
									map.put("flag", "a");
									map.put("cal_y", _year);
									map.put("cal_ymds", _calDateList.get(_calDateList.size() - 1).getCal_ymd());
									rMap = worksPrcDao.dPrcCalDate(map);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if (!"1".equals(r_code))
										throw new DefaultServiceException(rMap);
								}
							}
							if ("Y".equals(CommonUtil.isNull(mCal.get("next_year_yn")))) {
								String _year = (Integer.parseInt(year) + 1) + "";
								pMap.put("s_year", _year);
								List<CommonBean> _calDateList = worksDao.dGetCalDateList(pMap);
								if (_calDateList.size() > 0) {
									mCal.clear();
									CommonUtil.toExCalYmds(mCal, _calDateList, cal_month, cal_week, cal_day);

									map.put("flag", "i");
									map.put("cal_y", _year);
									map.put("cal_ymds", mCal.get("cal_ymds"));
									rMap = worksPrcDao.dPrcCalDate(map);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if (!"1".equals(r_code))
										throw new DefaultServiceException(rMap);

									map.put("flag", "a");
									map.put("cal_y", _year);
									map.put("cal_ymds", _calDateList.get(0).getCal_ymd());
									rMap = worksPrcDao.dPrcCalDate(map);
									r_code = CommonUtil.isNull(rMap.get("r_code"));
									if (!"1".equals(r_code))
										throw new DefaultServiceException(rMap);

									bChk = true;
								}
							}
						}
					}

				}
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public synchronized Map dPrcSshOwner(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		String flag = CommonUtil.isNull(map.get("flag"));
		try {
			HttpServletRequest req = (HttpServletRequest) map.get("REQUEST");

			String cmd_node = CommonUtil.isNull(map.get("cmd_node"));
			String cmd_owner = CommonUtil.isNull(map.get("cmd_owner"));
			if ("ssh_pw".equals(flag)) {
				String cmd_owner_pw = CommonUtil.toRsaDec(req, CommonUtil.isNull(map.get("cmd_owner_pw")));

				rMap = MyInfo.getInstance().isSshLogin(cmd_node, cmd_owner, cmd_owner_pw);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);

				map.put("cmd_owner_pw", CommonUtil.toCrypEnc(cmd_owner_pw));
			}

			rMap = worksPrcDao.dPrcSshOwner(map);
			r_code = CommonUtil.isNull(rMap.get("r_code"));
			if (!"1".equals(r_code))
				throw new DefaultServiceException(rMap);

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}

	public synchronized Map dPrcAgent(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			if ("ins".equals(map.get("flag")) || map.get("agent_name").getClass().equals(String.class)) {
				rMap = worksPrcDao.dPrcAgent(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			}

		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}
	
	// 21.07.05 관리자-작업설정관리-계정관리 페이지 추가
	public synchronized Map dPrcOwners(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			Map<String, String> reMap = new HashMap<String, String>();

			String c_cd[] = CommonUtil.isNull(map.get("c_cd")).split(",");

			reMap.put("flag", CommonUtil.isNull(map.get("flag")));

			Map dMap = new HashMap();
			dMap.put("flag", "delete_owner");
			rMap = worksPrcDao.dPrcCustomCode(dMap);

			if (c_cd.length > 0) {
				for (int i = 0; i < c_cd.length; i++) {
					if (c_cd[i].isEmpty())
						break;

					reMap.put("c_cd", c_cd[i]);
					reMap.put("c_nm", c_cd[i]);
					reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
					reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));

					rMap = worksPrcDao.dPrcCustomCode(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}
		} catch (DefaultServiceException dse) {
			throw dse;
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}
	
	//메뉴관리-상위메뉴
	public synchronized Map dPrcTopMenu(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		System.out.println(map);
		try{
			if("ins".equals(map.get("flag")) || map.get("menu_m_cd").getClass().equals(String.class)){
//				rMap = worksPrcDao.dPrcMBoardCodeM(map);
				rMap = worksPrcDao.dPrcTopMenu(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String menu_m_cds[] = (String[])map.get("menu_m_cd");
				for(int i=0;i<menu_m_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
//					rMap = worksPrcDao.dPrcMBoardCodeM(reMap);
					rMap = worksPrcDao.dPrcTopMenu(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	//메뉴관리-하위메뉴
	public synchronized Map dPrcSubMenu(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		try{
			if("ins".equals(map.get("flag")) || map.get("menu_b_cd").getClass().equals(String.class)){
//				rMap = worksPrcDao.dPrcMBoardCodeM(map);
				rMap = worksPrcDao.dPrcSubMenu(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String menu_b_cds[] = (String[])map.get("menu_b_cd");
				for(int i=0;i<menu_b_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
//					rMap = worksPrcDao.dPrcMBoardCodeM(reMap);
					rMap = worksPrcDao.dPrcSubMenu(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	//메뉴관리-시스템메뉴
	public synchronized Map dPrcSystemMenu(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		System.out.println(map);
		try{
			if("ins".equals(map.get("flag")) || map.get("system_gb_cd").getClass().equals(String.class)){
				rMap = worksPrcDao.dPrcSystemMenu(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String system_gb_cds[] = (String[])map.get("system_gb_cd");
				for(int i=0;i<system_gb_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
					rMap = worksPrcDao.dPrcSystemMenu(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
	//메뉴관리-업무메뉴
	public synchronized Map dPrcWorkMenu(Map map) throws Exception{
		Map rMap = new HashMap();
		String r_code = "";
		
		System.out.println(map);
		try{
			if("ins".equals(map.get("flag")) || map.get("work_gb_cd").getClass().equals(String.class)){
				rMap = worksPrcDao.dPrcWorkMenu(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
			}else{
				Map<String,String> reMap = new HashMap<String,String>();
				Set kSet = map.keySet();
				
				String work_gb_cds[] = (String[])map.get("work_gb_cd");
				for(int i=0;i<work_gb_cds.length;i++){
					
					Iterator<String> iter = kSet.iterator();
					while(iter.hasNext()){
						String key = iter.next();
						
						if(map.get(key).getClass().equals(String.class)){
							reMap.put(key,(String)map.get(key));
						}else if(map.get(key).getClass().equals(String[].class)){
							reMap.put(key,((String[])map.get(key))[i]);
						}
					}
					
					rMap = worksPrcDao.dPrcWorkMenu(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
				}
			}
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
	
    public List<CommonBean> dGetTopMenuList(Map map){
    	return worksDao.dGetTopMenuList(map);
	}
    public List<CommonBean> dGetSubMenuList(Map map){
    	return worksDao.dGetSubMenuList(map);
	}
    public List<CommonBean> dGetSystemMenuList(Map map){
    	return worksDao.dGetSystemMenuList(map);
	}
    public List<CommonBean> dGetWorkMenuList(Map map){
    	return worksDao.dGetWorkMenuList(map);
	}
    
    //공통경로 추가
    public synchronized Map dPrcDirCommon(Map map) throws Exception {
		Map rMap = new HashMap();
		String r_code = "";

		try {
			if("ins".equals(map.get("flag")) || "ins_server".equals(map.get("flag")) || "ins_group".equals(map.get("flag")) || "ins_user_group".equals(map.get("flag"))) {
				Map<String, String> reMap = new HashMap<String, String>();

				reMap.put("flag", CommonUtil.isNull(map.get("flag")));
				reMap.put("dir_nm", CommonUtil.isNull(map.get("dir_nm")));
				reMap.put("hostname", CommonUtil.isNull(map.get("hostname")));
				reMap.put("group_cd", CommonUtil.isNull(map.get("group_cd")));
				reMap.put("user_cd", CommonUtil.isNull(map.get("user_cd")));

				rMap = worksPrcDao.dPrcDirCommon(reMap);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			}else if (map.get("dir_nm").getClass().equals(String.class)) {
				rMap = worksPrcDao.dPrcDirCommon(map);
				r_code = CommonUtil.isNull(rMap.get("r_code"));
				if (!"1".equals(r_code))
					throw new DefaultServiceException(rMap);
			}else {
				Map<String, String> reMap = new HashMap<String, String>();
				Set kSet = map.keySet();
				
				String dir_nms[] = (String[]) map.get("dir_nm");
				for (int i = 0; i < dir_nms.length; i++) {

					Iterator<String> iter = kSet.iterator();
					while (iter.hasNext()) {
						String key = iter.next();

						if (map.get(key).getClass().equals(String.class)) {
							reMap.put(key, (String) map.get(key));
						} else if (map.get(key).getClass().equals(String[].class)) {
							reMap.put(key, ((String[]) map.get(key))[i]);
						}
					}
					rMap = worksPrcDao.dPrcDirCommon(reMap);
					r_code = CommonUtil.isNull(rMap.get("r_code"));
					if (!"1".equals(r_code))
						throw new DefaultServiceException(rMap);
				}
			}
		} catch (Exception e) {
			throw e;
		}

		return rMap;
	}
    
    // 업무관리-그룹관리-사용자목록추가
 	public synchronized Map dPrcUsers(Map map) throws Exception {
 		Map rMap = new HashMap();
 		String r_code = "";

 		try {
 			String flag	= CommonUtil.isNull(map.get("flag"));
 			String c_cd[] 		= CommonUtil.isNull(map.get("c_cd")).split(",");
			
 			if (c_cd.length > 0) {
	 			if(flag.equals("group_udt")) {
 					Map<String, String> reMap = new HashMap<String, String>();
 					reMap.put("flag", 		flag);
 					reMap.put("group_cd", 	CommonUtil.isNull(map.get("group_cd")));
 					
 	 				for (int i = 0; i < c_cd.length; i++) {
 	 					if (c_cd[i].isEmpty()) {
 	 						break;
 	 					}
 	 					reMap.put("user_cd", c_cd[i]);
 	 					reMap.put("ss_user_cd", CommonUtil.isNull(map.get("ss_user_cd")));
 	 					reMap.put("ss_user_ip", CommonUtil.isNull(map.get("ss_user_ip")));

 	 					rMap = worksPrcDao.dPrcUser(reMap);
 	 					r_code = CommonUtil.isNull(rMap.get("r_code"));
 	 					if (!"1".equals(r_code))
 	 						throw new DefaultServiceException(rMap);
 	 				}
	 			} else if (flag.equals("group_del")) {
 					Map dMap = new HashMap();
 					dMap.put("flag", flag);
 					
 	 				for (int i = 0; i < c_cd.length; i++) {
 	 					if (c_cd[i].isEmpty()) {
 	 						break;
 	 					}
 	 					dMap.put("user_cd", c_cd[i]);
 	 					dMap.put("group_cd", 	CommonUtil.isNull(map.get("group_cd")));
 	 					dMap.put("ss_user_cd", 	CommonUtil.isNull(map.get("ss_user_cd")));
 	 					dMap.put("ss_user_ip", 	CommonUtil.isNull(map.get("ss_user_ip")));

 	 					rMap = worksPrcDao.dPrcUser(dMap);
 	 					r_code = CommonUtil.isNull(rMap.get("r_code"));
 	 					if (!"1".equals(r_code)) {
 	 						throw new DefaultServiceException(rMap);
	 	 				}
	 	 			}
	 			}
 			}
 		} catch (DefaultServiceException dse) {
 			throw dse;
 		} catch (Exception e) {
 			throw e;
 		}

 		return rMap;
 	}
 	
 	public List dGetNewDayYnList(Map map) throws Exception{
		return worksDao.dGetNewDayYnList(map);
	}

	@Override
	public Map dPrcLog(Map map) throws Exception {
		Map rMap = new HashMap();
		
		try{
			rMap = worksPrcDao.dPrcLog(map);
			
			String r_code = CommonUtil.isNull(rMap.get("r_code"));
			if( !"1".equals(r_code) ) throw new DefaultServiceException(rMap);
		
		}catch(DefaultServiceException dse){
			throw dse;
		}catch(Exception e){
			throw e;
		}
		
		return rMap;
	}
}
