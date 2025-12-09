-- liquibase formatted sql
-- changeset HALO:1764324881754 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\prohalo_factorydata.sql
-- sqlcl_snapshot src/database/halo/package_bodies/prohalo_factorydata.sql:null:385cb6a1b7928c8120c1982aa698628963b3872e:create

create or replace 
PACKAGE BODY HALO.PROHALO_FACTORYDATA IS
/******************************************************************************
PURPOSE:    Manages sync. of master data from ProHALO
AUTHOR:     Peter Stroyer Pallesen

Ver        Date        Author      Description
---------  ----------  ---------   ------------------------------------
7.1       2025-05-06  JD          Added Territories Filter
7.0       2025-04-11  JD          HLP-10075: Switch to multi-tenancy
6.1       2025-01-30  AJ          HLP-11245 Changed procedure SYNC_EXT_ENTITIES, SYNC_REG_INTEL and SET_HEADERS to add last run date to fetch delta
5.1       2024-09-03  lomaxd      Merged Stjepan's lost changes and made package legible!
5.0       2024-07-12  Stjepan B.  HLP-9041: Changes to support multi-tenant solution
3.0       2023-05-25  Stjepan B.  HLP-4996: Changed sync attachments in call to GOM_ADD_ATTACHMENT from source object_store_ref_key to null (to take target revision and folder)
4.0       2024-02-12  AJ          HLP-7772: k_PROHALO_root_org as it will be calculated GLOBAL_CONFIG.GET_ROOT_ORGANISATION
3.0       2024-01-26  Stjepan B.  HLP-7780: Changes to support multi-tenant solution
2.0       2023-02-02  PSP         Added due date refresh  
1.0       2022-12-13  PSP         HLP-3142:  Created

******************************************************************************/

   l_JSON CLOB;
   L_EXISTS NUMBER;
   l_Master_ID NUMBER;
   l_Revision NUMBER;
   l_DetailedFormExists NUMBER;
   l_DueDate DATE;

   PROCEDURE SET_HEADERS(last_run_date in date default null) IS 
	v_auth_timestamp   VARCHAR2(50 CHAR);
	v_auth_hash_key    VARCHAR2(2000);
	v_auth_tenant_id   NUMBER := k_PROHALO_entity_id;
	v_auth_secret_key  VARCHAR2(200) := k_PROHALO_entitysecretkey;
   BEGIN      

	SELECT
        to_char(TO_TIMESTAMP_TZ(to_char(current_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
                'YYYY-MM-DD HH24:MI:SS') AT TIME ZONE 'UTC',
                'YYYY-MM-DD"T"HH24:MI:SS')
	INTO v_auth_timestamp
	FROM dual;

	SELECT sys.dbms_crypto.hash(utl_raw.cast_to_raw('TEN'
												|| to_char(v_auth_tenant_id)
												|| ';'
												|| v_auth_timestamp
                                                || ';'
												|| v_auth_secret_key),
												4)
	into v_auth_hash_key
	FROM DUAL;

	APEX_WEB_SERVICE.G_REQUEST_HEADERS.DELETE();
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(1).NAME := 'Content-Type'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(1).VALUE := 'application/json';
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(2).NAME := 'Authorization'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(2).VALUE := K_PROHALO_AUTHORIZATION;
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(3).NAME := 'Tenant_ID'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(3).VALUE := v_auth_tenant_id;
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(4).NAME := 'Auth_Hash'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(4).VALUE := v_auth_hash_key;
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(5).NAME := 'Auth_Timestamp'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(5).VALUE := v_auth_timestamp;

	APEX_WEB_SERVICE.G_REQUEST_HEADERS(6).NAME := 'master_orgentity_id'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(6).VALUE := K_PROHALO_ROOT_ORG;
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(7).NAME := 'LAST_RUN_DATE'; 
	APEX_WEB_SERVICE.G_REQUEST_HEADERS(7).VALUE := last_run_date;
   END;

   ------------------------------------------------------------
   PROCEDURE SYNC_ATTACHMENTS (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Entity_ID IN NUMBER, p_Target_Master_ID IN NUMBER) IS
   ------------------------------------------------------------        
      l_master_idatt NUMBER := p_Master_ID;
      l_revisionatt NUMBER := p_Revision;
      l_attachment BLOB := EMPTY_BLOB();
      l_attachmentid NUMBER;

   BEGIN
      HALO_CTX.SET_CONTEXT('HALO_ENTITY_ID', p_Entity_ID);

      -- Additional headers for territory
      SET_HEADERS;
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).NAME := 'master_id'; 
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).VALUE := L_MASTER_IDATT;

      l_JSON := APEX_WEB_SERVICE.MAKE_REST_REQUEST
      (
         p_url => K_ATTACHMENTSURL,
         p_http_method => 'GET'
      );   

      IF APEX_WEB_SERVICE.G_STATUS_CODE NOT IN (200, 202) THEN
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_ATTACHMENTS', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for attachments. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE);
      ELSE

         -- Clean attachments list
         DELETE FROM GOM_ATTACHMENT WHERE MASTER_ID = p_target_master_id AND REVISION = l_revisionatt;

         BEGIN
            FOR R IN 
            (
               SELECT 
                  JT.MASTER_ID_SOURCE,
                  JT.REVISION_SOURCE,
                  JT.OBJECT_STORE_REF_KEY_SOURCE,
                  JT.FILENAME_SOURCE,
                  JT.TITLE_SOURCE,
                  JT.DESCRIPTION_SOURCE,
                  JT.AUTHOR_SOURCE,
                  JT.COMMENTS_SOURCE,
                  JT.RELATED_NARRATIVE_SOURCE,
                  JT.PRESIGNEDURL_SOURCE
               FROM DUAL,
               JSON_TABLE
               (
                  l_JSON,
                  '$.items[*]'
                  COLUMNS
                  (                                    
                     /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                     ID_SOURCE NUMBER PATH '$.ID',
                     MASTER_ID_SOURCE NUMBER PATH '$.MASTER_ID',
                     REVISION_SOURCE NUMBER PATH '$.REVISION',
                     OBJECT_STORE_REF_KEY_SOURCE VARCHAR2 PATH '$.OBJECT_STORE_REF_KEY',
                     FILENAME_SOURCE VARCHAR2 PATH '$.FILENAME',
                     TITLE_SOURCE VARCHAR2 PATH '$.TITLE',
                     DESCRIPTION_SOURCE VARCHAR2 PATH '$.DESCRIPTION',
                     AUTHOR_SOURCE VARCHAR2 PATH '$.AUTHOR',
                     COMMENTS_SOURCE VARCHAR2 PATH '$.COMMENTS',
                     RELATED_NARRATIVE_SOURCE CLOB PATH '$.RELATED_NARRATIVE',
                     PRESIGNEDURL_SOURCE VARCHAR2 PATH '$.PRESIGNEDURL'
                  )
               ) AS "JT"
            )
            LOOP

               IF p_target_master_id IS NOT NULL AND R.PRESIGNEDURL_SOURCE IS NOT NULL THEN 

                  l_attachment := GOM_DOWNLOAD_URL_OBJECT_BLOB(R.PRESIGNEDURL_SOURCE);

                  IF l_attachment IS NOT NULL AND l_master_idatt IS NOT NULL THEN

                     -- Upload attachments
                     GOM_ADD_ATTACHMENT
                     ( 
                        p_master_id => p_target_master_id,  
                        p_revision => l_revisionatt,  
                        p_object_store_ref_key => NULL,   -- HLP-4996: Stjepan
                        p_filename => R.FILENAME_SOURCE,  
                        p_title => R.TITLE_SOURCE,  
                        p_description => R.DESCRIPTION_SOURCE,  
                        p_author => R.AUTHOR_SOURCE,  
                        p_comments =>  R.COMMENTS_SOURCE,  
                        p_related_narrative => R.RELATED_NARRATIVE_SOURCE, 
                        p_blob => L_ATTACHMENT, 
                        p_id => L_ATTACHMENTID
                     );

                  END IF;

               END IF;

            END LOOP;

         EXCEPTION
            WHEN OTHERS THEN     
               HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_ATTACHMENTS', K_LL_ERROR, 'Unable to sync. attachments for record ' || p_Target_Master_ID || '. ' || SQLERRM || p_Revision);
         END;

         COMMIT;

      END IF;

   EXCEPTION
      WHEN OTHERS THEN 
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_ATTACHMENTS', K_LL_ERROR, 'Unable to connect to the PROHALO endpoint for attachments. ' || SQLERRM);
   END;


   ------------------------------------------------------------
   PROCEDURE SYNC_LINKS (p_master_id IN NUMBER, p_revision IN NUMBER, p_entity_id IN NUMBER, p_target_master_id IN NUMBER) IS
   ------------------------------------------------------------        
      l_master_idlinks NUMBER := p_master_id;
      l_revisionlinks NUMBER := p_revision;
      v_linked_master_id NUMBER;

   BEGIN
      HALO_CTX.SET_CONTEXT ('HALO_ENTITY_ID', p_entity_id);

      -- Additional headers for territory (standard headers are set by calling PROC)
      SET_HEADERS;
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).NAME := 'master_id'; 
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).VALUE := l_master_idlinks;

      l_JSON := APEX_WEB_SERVICE.MAKE_REST_REQUEST
      (
         p_url => k_linksurl,
         p_http_method => 'GET'
      );   

      IF APEX_WEB_SERVICE.G_STATUS_CODE NOT IN (200, 202) THEN
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_LINKS', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for links. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE);
      ELSE

         -- Clean country list
         DELETE FROM GOM_PROCESS_MASTER_LINKED_RECORDS WHERE MASTER_ID = p_Target_Master_ID AND REVISION = L_REVISIONLINKS;

         BEGIN
            FOR R IN 
            (
               SELECT JT.ID_SOURCE, JT.MASTER_ID_SOURCE, JT.LINKED_MASTER_ID_SOURCE, JT.LINK_TYPE_ID_SOURCE, JT.REASON_SOURCE, JT.REVISION_SOURCE
               FROM   DUAL,
               JSON_TABLE
               (
                  l_JSON, '$.items[*]'
                  COLUMNS
                  (                                    
                     /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                     ID_SOURCE NUMBER PATH '$.ID',
                     MASTER_ID_SOURCE NUMBER PATH '$.MASTER_ID',
                     LINKED_MASTER_ID_SOURCE NUMBER PATH '$.LINKED_MASTER_ID',
                     LINK_TYPE_ID_SOURCE NUMBER PATH '$.LINK_TYPE_ID',
                     REASON_SOURCE VARCHAR2 PATH '$.REASON',
                     REVISION_SOURCE NUMBER PATH '$.REVISION'
                  )
               ) AS JT
            )
            LOOP

               IF l_master_idlinks IS NOT NULL THEN 
               BEGIN
                  SELECT MASTER_ID
                  INTO v_linked_master_id
                  FROM GOM_PROCESS_MASTER M
                  WHERE SOURCE_SYSTEM_REF = TO_CHAR(R.LINKED_MASTER_ID_SOURCE)
                  AND CURRENT_REVISION = 1;
               EXCEPTION when no_data_found then
               CONTINUE;
               END;

                  INSERT INTO GOM_PROCESS_MASTER_LINKED_RECORDS (MASTER_ID, LINKED_MASTER_ID, LINK_TYPE_ID, REASON, REVISION)
                  VALUES (p_target_master_id, v_linked_master_id, R.LINK_TYPE_ID_SOURCE, R.REASON_SOURCE, L_REVISIONLINKS);    
               END IF;

            END LOOP;

         EXCEPTION
            WHEN OTHERS THEN     
               HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_LINKS', K_LL_ERROR, 'Unable to sync. links for record ' || p_Target_Master_ID || '. ' || SQLERRM || p_Revision);
         END;

         COMMIT;

      END IF;

   EXCEPTION
      WHEN OTHERS THEN 
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_LINKS', K_LL_ERROR, 'Unable to connect to the PROHALO endpoint for links. ' || SQLERRM);
   END;


   ------------------------------------------------------------
   PROCEDURE SYNC_ALL_LINKS (p_Entity_ID IN NUMBER) IS
   ------------------------------------------------------------        
   BEGIN
      HALO_CTX.SET_CONTEXT ('HALO_ENTITY_ID', p_Entity_ID);
      FOR R IN
      (
         SELECT MASTER_ID, REVISION, SOURCE_SYSTEM_REF
         FROM   GOM_PROCESS_MASTER
         WHERE  NVL(MASTER_DEACTIVATED, 0) = 0
         AND    CURRENT_REVISION = 1
         AND    MASTER_ORGENTITY_ID = K_PROHALO_TENANT_ORG
         AND    MASTER_CREATED_BY = 'GRIP_DATA'
         AND    MASTER_WF_ID IN (SELECT WF_ID FROM GOM_WF WHERE WF_COREPROCESS = 6)
      )
      LOOP
         BEGIN
            SYNC_LINKS (p_Master_ID => TO_NUMBER(R.SOURCE_SYSTEM_REF), p_Revision => R.REVISION, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => R.MASTER_ID);
         EXCEPTION
            WHEN OTHERS THEN
               GOM_WRITE_LOG ('ERROR - PROHALO_FACTORYDATA.SYNC_ALL_LINKS: Failed to sync. links for ' || R.MASTER_ID || '. ' ||SQLERRM);
         END;
      END LOOP;
   END;

   ------------------------------------------------------------
   PROCEDURE SYNC_ALL_ATTACHMENTS (p_Entity_ID IN NUMBER) IS
   ------------------------------------------------------------        
   BEGIN
      HALO_CTX.SET_CONTEXT('HALO_ENTITY_ID', p_Entity_ID);
      FOR R IN
      (
         SELECT MASTER_ID, REVISION, SOURCE_SYSTEM_REF
         FROM   GOM_PROCESS_MASTER
         WHERE  NVL(MASTER_DEACTIVATED, 0) = 0
         AND    CURRENT_REVISION = 1
         AND    MASTER_ORGENTITY_ID = K_PROHALO_TENANT_ORG
         AND    MASTER_CREATED_BY = 'GRIP_DATA'
         AND    MASTER_WF_ID IN (SELECT WF_ID FROM GOM_WF WHERE WF_COREPROCESS = 6)
      )
      LOOP
         BEGIN
            SYNC_ATTACHMENTS(p_Master_ID => TO_NUMBER (R.SOURCE_SYSTEM_REF), p_Revision => R.REVISION, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => R.MASTER_ID);
         EXCEPTION
            WHEN OTHERS THEN
               GOM_WRITE_LOG('ERROR - PROHALO_FACTORYDATA.SYNC_ALL_ATTACHMENTS: Failed to upload attachments for ' || R.MASTER_ID || '. ' ||SQLERRM);
         END;
      END LOOP;
   END;

   ------------------------------------------------------------
   PROCEDURE SYNC_TERRITORIES (p_Master_ID IN NUMBER, p_Revision IN NUMBER, p_Entity_ID IN NUMBER, p_Target_Master_ID IN NUMBER) IS
   ------------------------------------------------------------        
      l_master_id_ter      NUMBER := p_Master_ID;
      l_RevisionTer        NUMBER := p_Revision;
      l_territory_exists   NUMBER;

   BEGIN
      HALO_CTX.SET_CONTEXT ('HALO_ENTITY_ID', p_Entity_ID);
      -- Additional headers for territory (standard headers are set by calling PROC)
      SET_HEADERS;
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).NAME := 'master_id'; 
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).VALUE := L_MASTER_ID_TER;

      l_JSON := APEX_WEB_SERVICE.MAKE_REST_REQUEST
      (
         p_url => k_countriesurl,
         p_http_method => 'GET'
      );   

      IF APEX_WEB_SERVICE.G_STATUS_CODE NOT IN (200, 202) THEN
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_TERRITORIES', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for countries. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE );
      ELSE
         -- Clean country list
         --DELETE FROM GOM_PROCESS_MASTER_X_TERRITORY WHERE GXT_MASTER_ID = l_master_id_Ter AND GXT_REVISION = l_RevisionTer;
         INSERT INTO TMP_JSON_IMPORT_PROHALO (DATE_START, JSON_DATA) VALUES (SYSDATE, l_JSON);
         BEGIN
            FOR R IN 
            (
               SELECT JT.GXT_TERRITORY_ID
               FROM DUAL,
               JSON_TABLE
               (
                  l_JSON, '$.items[*]'
                  COLUMNS
                  (                                    
                     /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                     GXT_MASTER_ID  VARCHAR2 PATH '$.GXT_MASTER_ID',
                     GXT_TERRITORY_ID VARCHAR2 PATH '$.GXT_TERRITORY_ID',
                     GXT_REVISION  VARCHAR2 PATH '$.GXT_REVISION'
                  )
               ) AS "JT"
            )
            LOOP
               IF p_Target_Master_ID IS NOT NULL THEN

                  SELECT COUNT(GXT_TERRITORY_ID)
                  INTO L_TERRITORY_EXISTS
                  FROM GOM_PROCESS_MASTER_X_TERRITORY
                  WHERE GXT_TERRITORY_ID=R.GXT_TERRITORY_ID
                  AND GXT_MASTER_ID = p_Target_Master_ID
                  AND GXT_REVISION = l_RevisionTer;

                  IF L_TERRITORY_EXISTS>0 THEN
                     NULL;
                  ELSIF L_TERRITORY_EXISTS=0 THEN
                     INSERT INTO GOM_PROCESS_MASTER_X_TERRITORY (GXT_MASTER_ID, GXT_TERRITORY_ID, GXT_REVISION)
                     VALUES (p_Target_Master_ID, R.GXT_TERRITORY_ID, l_RevisionTer);
                  END IF;

               END IF;
            END LOOP;

            DELETE FROM GOM_PROCESS_MASTER_X_TERRITORY
            WHERE  GXT_MASTER_ID = p_Target_Master_ID
            AND    GXT_REVISION = l_RevisionTer
            AND    GXT_TERRITORY_ID NOT IN
            (
               SELECT JT.GXT_TERRITORY_ID
               FROM   DUAL,
               JSON_TABLE
               (
                  l_JSON,
                  '$.items[*]'
                  COLUMNS
                  (
                     /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                     GXT_MASTER_ID VARCHAR2 PATH '$.GXT_MASTER_ID',
                     GXT_TERRITORY_ID VARCHAR2 PATH '$.GXT_TERRITORY_ID',
                     GXT_REVISION VARCHAR2 PATH '$.GXT_REVISION'
                  )
               ) AS "JT"
            );

         EXCEPTION
            WHEN OTHERS THEN     
               HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_TERRITORIES', K_LL_ERROR, 'Unable to sync. territories for record ' || p_Target_Master_ID || '. ' || SQLERRM || p_Revision);
         END;

   COMMIT;

   END IF;

   EXCEPTION
      WHEN OTHERS THEN 
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_TERRITORIES', K_LL_ERROR, 'Unable to connect to the PROHALO endpoint for territories. ' || SQLERRM);
   END;

   ------------------------------------------------------------
   PROCEDURE SYNC_EXT_ENTITIES (p_Entity_ID IN NUMBER) IS
   ------------------------------------------------------------
      l_UpdateWorkflow NUMBER := 0;
      l_InstanceID NUMBER := 0;
      l_MasterCreated TIMESTAMP := NULL;
      l_New_Master_ID NUMBER;
      l_last_run_date date;
   BEGIN
      -- Get ext. entity data
      BEGIN
         HALO_CTX.SET_CONTEXT ('HALO_ENTITY_ID', p_Entity_ID);
         BEGIN
           select LV_CHARVAL2 
		     into l_last_run_date 
		     from gom_lv 
            where lv_refid = 45 
              and upper(LV_CHARVAL1) = upper('SYNC_EXT_ENTITIES_LAST_RUN_DATE') 
              and upper(LV_CHARVAL3) = upper('ENABLED'); 
         EXCEPTION when no_data_found then
            l_last_run_date:=null;
         END;

         SET_HEADERS(l_last_run_date);

         l_JSON := APEX_WEB_SERVICE.MAKE_REST_REQUEST(
         P_URL => K_EXTERNALENTITIESURL,
         P_HTTP_METHOD => 'GET');   

         IF APEX_WEB_SERVICE.G_STATUS_CODE NOT IN (200, 202) THEN
            HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_EXT_ENTITIES', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for ext. entities. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE );
         ELSE
            -- Process PROHALO dataset
            FOR R IN 
            (
               SELECT JT.*
               FROM DUAL,
               JSON_TABLE
               (
                  l_JSON, '$.items[*]'
                  COLUMNS
                  (                                    
                     /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                     SOURCE_SYSTEM_REF_SOURCE VARCHAR2 PATH '$.SOURCE_SYSTEM_REF',
                     MASTER_PRIORITY_SOURCE NUMBER PATH '$.MASTER_PRIORITY',
                     MASTER_CONTENTS_SOURCE CLOB PATH '$.MASTER_CONTENTS',
                     MASTER_PRIORITY_OVERRIDE_SOURCE NUMBER PATH '$.MASTER_PRIORITY_OVERRIDE',
                     MASTER_SUMMARY_SOURCE CLOB PATH '$.MASTER_SUMMARY',
                     MASTER_CREATED_BY_SOURCE VARCHAR2 PATH '$.MASTER_CREATED_BY',
                     MASTER_STATUS_SOURCE NUMBER PATH '$.MASTER_STATUS',
                     MASTER_STATUS_COMMENTS_SOURCE VARCHAR2 PATH '$.MASTER_STATUS_COMMENTS',
                     MASTER_FACTORYLOCKED_SOURCE NUMBER PATH '$.MASTER_FACTORYLOCKED',
                     MASTER_ID_SOURCE NUMBER PATH '$.MASTER_ID',
                     MASTER_ORGENTITY_ID_SOURCE NUMBER PATH '$.MASTER_ORGENTITY_ID',
                     MASTER_PRODUCT_ID_SOURCE NUMBER PATH '$.MASTER_PRODUCT_ID',
                     MASTER_STUDY_ID_SOURCE NUMBER PATH '$.MASTER_STUDY_ID',
                     MASTER_TITLE_SOURCE VARCHAR2 PATH '$.MASTER_TITLE',
                     MASTER_DESCRIPTION_SOURCE VARCHAR2 PATH '$.MASTER_DESCRIPTION',
                     MASTER_WF_ID_SOURCE NUMBER PATH '$.MASTER_WF_ID',
                     MASTER_NOTES_SOURCE VARCHAR2 PATH '$.MASTER_NOTES',
                     MASTER_TYPE_SOURCE NUMBER PATH '$.MASTER_TYPE',
                     MASTER_COREPROCESS_SOURCE NUMBER PATH '$.MASTER_COREPROCESS',
                     MASTER_PARENT_ID_SOURCE NUMBER PATH '$.MASTER_PARENT_ID',
                     MASTER_ORGENTITY_DEST_ID_SOURCE NUMBER PATH '$.MASTER_ORGENTITY_DEST_ID',
                     MASTER_USER_ID_SOURCE VARCHAR2 PATH '$.MASTER_USER_ID',
                     REVISION_SOURCE NUMBER PATH '$.REVISION',
                     CURRENT_REVISION_SOURCE NUMBER PATH '$.CURRENT_REVISION',
                     MASTER_WORKFLOW_COMPLETE_SOURCE NUMBER PATH '$.MASTER_WORKFLOW_COMPLETE',
                     MASTER_URL_SOURCE VARCHAR2 PATH '$.MASTER_URL',
                     MASTER_SNIPPETS_SOURCE VARCHAR2 PATH '$.MASTER_SNIPPETS',
                     MASTER_APPROVED_REVISION_SOURCE NUMBER PATH '$.MASTER_APPROVED_REVISION',
                     MASTER_DEACTIVATED_SOURCE NUMBER PATH '$.MASTER_DEACTIVATED',
                     ORGENTITIES_PHONE_SOURCE VARCHAR2 PATH '$.ORGENTITIES_PHONE',
                     ORGENTITIES_24H_SOURCE VARCHAR2 PATH '$.ORGENTITIES_24H',
                     ORGENTITIES_FAX_SOURCE VARCHAR2 PATH '$.ORGENTITIES_FAX',
                     ORGENTITIES_EMAIL_SOURCE VARCHAR2 PATH '$.ORGENTITIES_EMAIL',
                     ORGENTITIES_EU_OBLIGATIONS_SOURCE NUMBER PATH '$.ORGENTITIES_EU_OBLIGATIONS',
                     ORGENTITIES_OTHER_CONTACTS_SOURCE VARCHAR2 PATH '$.ORGENTITIES_OTHER_CONTACTS',
                     ORGENTITIES_URL_SOURCE VARCHAR2 PATH '$.ORGENTITIES_URL',
                     ORGENTITIES_BLINDED_IDENTIFIER_SOURCE VARCHAR2 PATH '$.ORGENTITIES_BLINDED_IDENTIFIER',
                     ORGENTITIES_BENCHMARK_GROUPING_SOURCE NUMBER PATH '$.ORGENTITIES_BENCHMARK_GROUPING',
                     ORGENTITIES_EMAIL_CLIN_SOURCE VARCHAR2 PATH '$.ORGENTITIES_EMAIL_CLIN',
                     ORGENTITIES_EMAIL_OTHER_SOURCE VARCHAR2 PATH '$.ORGENTITIES_EMAIL_OTHER',
                     ORGENTITIES_CONTRACT_NO_SOURCE VARCHAR2 PATH '$.ORGENTITIES_CONTRACT_NO',
                     ORGENTITIES_ROLES_DESCRIPTION_SOURCE VARCHAR2 PATH '$.ORGENTITIES_ROLES_DESCRIPTION',
                     ORGENTITIES_PRODUCT_FAMILIES_SOURCE VARCHAR2 PATH '$.ORGENTITIES_PRODUCT_FAMILIES',
                     ORGENTITIES_PRODUCT_DESCRIPTION_SOURCE VARCHAR2 PATH '$.ORGENTITIES_PRODUCT_DESCRIPTION',
                     ORGENTITIES_STATE_SOURCE VARCHAR2 PATH '$.ORGENTITIES_STATE',
                     ORGENTITIES_NAME_CLEANED_SOURCE VARCHAR2 PATH '$.ORGENTITIES_NAME_CLEANED',
                     E2B_IDENTIFIER_SOURCE VARCHAR2 PATH '$.E2B_IDENTIFIER',
                     E2B_ORGANIZATION_SOURCE VARCHAR2 PATH '$.E2B_ORGANIZATION',
                     E2B_DEPARTMENT_SOURCE VARCHAR2 PATH '$.E2B_DEPARTMENT',
                     E2B_TITLE_SOURCE VARCHAR2 PATH '$.E2B_TITLE',
                     E2B_GIVENNAME_SOURCE VARCHAR2 PATH '$.E2B_GIVENNAME',
                     E2B_MIDDLENAME_SOURCE VARCHAR2 PATH '$.E2B_MIDDLENAME',
                     E2B_FAMILYNAME_SOURCE VARCHAR2 PATH '$.E2B_FAMILYNAME',
                     E2B_STREETADDRESS_SOURCE VARCHAR2 PATH '$.E2B_STREETADDRESS',
                     E2B_CITY_SOURCE VARCHAR2 PATH '$.E2B_CITY',
                     E2B_STATE_SOURCE VARCHAR2 PATH '$.E2B_STATE',
                     E2B_POSTCODE_SOURCE VARCHAR2 PATH '$.E2B_POSTCODE',
                     E2B_COUNTRYCODE_SOURCE VARCHAR2 PATH '$.E2B_COUNTRYCODE',
                     E2B_TEL_SOURCE VARCHAR2 PATH '$.E2B_TEL',
                     E2B_TELEXTENSION_SOURCE VARCHAR2 PATH '$.E2B_TELEXTENSION',
                     E2B_TELCOUNTRYCODE_SOURCE VARCHAR2 PATH '$.E2B_TELCOUNTRYCODE',
                     E2B_FAX_SOURCE VARCHAR2 PATH '$.E2B_FAX',
                     E2B_FAXEXTENSION_SOURCE VARCHAR2 PATH '$.E2B_FAXEXTENSION',
                     E2B_FAXCOUNTRYCODE_SOURCE VARCHAR2 PATH '$.E2B_FAXCOUNTRYCODE',
                     E2B_EMAILADDRESS_SOURCE VARCHAR2 PATH '$.E2B_EMAILADDRESS',
                     E2B_TYPE_SOURCE NUMBER PATH '$.E2B_TYPE',
                     ORGENTITIES_TYPE_SOURCE NUMBER PATH '$.ORGENTITIES_TYPE',
                     ORGENTITIES_AGREEMENTID_SOURCE VARCHAR2 PATH '$.ORGENTITIES_AGREEMENTID',
                     ORGENTITIES_AGREEMENTDESCR_SOURCE VARCHAR2 PATH '$.ORGENTITIES_AGREEMENTDESCR',
                     ORGENTITIES_NAME_SOURCE VARCHAR2 PATH '$.ORGENTITIES_NAME',
                     ORGENTITIES_ADDRESS_SOURCE VARCHAR2 PATH '$.ORGENTITIES_ADDRESS',
                     ORGENTITIES_POSTAL_SOURCE VARCHAR2 PATH '$.ORGENTITIES_POSTAL',
                     ORGENTITIES_CITY_SOURCE VARCHAR2 PATH '$.ORGENTITIES_CITY',
                     ORGENTITIES_COUNTRY_SOURCE NUMBER PATH '$.ORGENTITIES_COUNTRY',
                     ORGENTITIES_LASTCHANGED_SOURCE TIMESTAMP(6) PATH '$.ORGENTITIES_LASTCHANGED',
                     ORGENTITIES_ID_SOURCE NUMBER PATH '$.ORGENTITIES_ID',
                     ORGENTITIES_CHANGEDBY_SOURCE NUMBER PATH '$.ORGENTITIES_CHANGEDBY',
                     ORGENTITIES_REP_DESTINATION_SOURCE NUMBER PATH '$.ORGENTITIES_REP_DESTINATION',
                     PARENT_ID_SOURCE NUMBER PATH '$.PARENT_ID',
                     COMMENT_ORG_SOURCE VARCHAR2 PATH '$.COMMENT_ORG',
                     SENDER_LOCAL_CODE_SOURCE VARCHAR2 PATH '$.SENDER_LOCAL_CODE',
                     HALO_CODE_SOURCE VARCHAR2 PATH '$.HALO_CODE',
                     MASTER_CREATETIME_SOURCE VARCHAR2 PATH '$.MASTER_CREATETIME'                                        
                  )
               ) AS "JT"
            )
            LOOP
               -- Process row / entity (max is used to avoid error if record do not exist)
               SELECT COUNT(1), MAX(REVISION), MAX(MASTER_CREATETIME), MAX(MASTER_ID)
               INTO L_EXISTS, l_Revision, l_MasterCreated, l_New_Master_ID
               FROM GOM_PROCESS_MASTER M
               WHERE SOURCE_SYSTEM_REF = TO_CHAR(R.MASTER_ID_SOURCE)
               AND CURRENT_REVISION = 1;

               -- Update mode - skip workflow logic and just update data
               IF K_PROHALO_OVERRIDE = 1 AND L_EXISTS > 0 THEN
                  NULL;

               -- PROHALO is not updated since last transfer > Skip
               ELSIF 
                  TO_TIMESTAMP(R.MASTER_CREATETIME_SOURCE, 'YYYY-MM-DD HH24:MI:SS') <= l_MasterCreated THEN CONTINUE;

               -- Workflow tasks - Record exists and workflow is completed --> Upversion
               ELSIF L_EXISTS = 1 AND GOM_WF_CURRENT_TASK_ID(l_New_Master_ID) IS NULL AND TO_TIMESTAMP(R.MASTER_CREATETIME_SOURCE, 'YYYY-MM-DD HH24:MI:SS') > l_MasterCreated THEN 

                  GOM_RESTART_WORKFLOW(P_MASTER_WF_ID => R.MASTER_WF_ID_SOURCE, p_Master_ID => l_New_Master_ID, P_NEW_REVISION => l_Revision);  
                  l_Master_ID := l_New_Master_ID;
                  l_UpdateWorkflow := 1;

               -- Record already exists, revisions are aligned and workflow is not complete --> Restart workflow without upversioning
               ELSIF L_EXISTS = 1 AND GOM_WF_CURRENT_TASK_ID(l_New_Master_ID) IS NOT NULL THEN 

                  GOM_COMPLETE_WF_STEP_NEW_TASK(p_WF_Task_Instance_ID => GOM_WF_CURRENT_TASK_INST_ID(l_New_Master_ID), P_WF_NEXT_TASK_ID =>
                  GOM_GET_FIRST_WF_TASK_ID(R.MASTER_WF_ID_SOURCE), p_Completed_Time => CURRENT_DATE, P_NEW_REVISION => 0);

                  l_Master_ID := l_New_Master_ID;
                  l_UpdateWorkflow := 1;

               ELSIF R.MASTER_DEACTIVATED_SOURCE = 1 THEN
                  -- Not in target environment and already deleted > Skip / do nothing
                  CONTINUE;    

               ELSIF L_EXISTS = 0 THEN
              
                  -- Record does not exist - create base record (obs, this also creates gom_orgentities)
                  GOM_CREATE_NEW_RECORD
                  (
                     P_WF_COREPROCESS   => R.MASTER_COREPROCESS_SOURCE,
                     P_TITLE            => R.MASTER_TITLE_SOURCE,
                     P_WF_ID            => R.MASTER_WF_ID_SOURCE,
                     P_NEW_RECORD       => l_New_Master_ID,
                     P_TAG              => 'PROHALO MASTER DATA',
                     P_SOURCE_ID        => R.MASTER_ID_SOURCE -- We use this to "override" the normal creation of a sequenced master_id
                  );

                  l_Revision := 1;
                  l_UpdateWorkflow := 1;
                  l_Master_ID := l_New_Master_ID;

               END IF;

               -- Now, populate data in the new/updated record
               BEGIN

                  UPDATE GOM_PROCESS_MASTER SET 
                     SOURCE_SYSTEM_REF = R.MASTER_ID_SOURCE,
                     MASTER_PRIORITY = R.MASTER_PRIORITY_SOURCE,
                     MASTER_CONTENTS = R.MASTER_CONTENTS_SOURCE,
                     MASTER_PRIORITY_OVERRIDE = R.MASTER_PRIORITY_OVERRIDE_SOURCE,
                     MASTER_SUMMARY = R.MASTER_SUMMARY_SOURCE,
                     MASTER_CREATED_BY = 'GRIP_DATA',
                     MASTER_STATUS = R.MASTER_STATUS_SOURCE,
                     MASTER_STATUS_COMMENTS = R.MASTER_STATUS_COMMENTS_SOURCE,
                     MASTER_FACTORYLOCKED = 1,
                     MASTER_ORGENTITY_ID = K_PROHALO_TENANT_ORG,
                     MASTER_TITLE = R.MASTER_TITLE_SOURCE,
                     MASTER_DESCRIPTION = R.MASTER_DESCRIPTION_SOURCE,
                     MASTER_WF_ID = R.MASTER_WF_ID_SOURCE,
                     MASTER_NOTES = R.MASTER_NOTES_SOURCE,
                     MASTER_TYPE = R.MASTER_TYPE_SOURCE,
                     MASTER_COREPROCESS = R.MASTER_COREPROCESS_SOURCE,
                     MASTER_PARENT_ID = NULL,
                     MASTER_ORGENTITY_DEST_ID = R.MASTER_ORGENTITY_DEST_ID_SOURCE,
                     MASTER_USER_ID = NULL,
                     MASTER_URL = R.MASTER_URL_SOURCE,
                     MASTER_DEACTIVATED = R.MASTER_DEACTIVATED_SOURCE
                  WHERE MASTER_ID = l_New_Master_ID
                  AND REVISION = l_Revision;

                  UPDATE GOM_ORGENTITIES SET 
                     ORGENTITIES_PHONE = R.ORGENTITIES_PHONE_SOURCE,
                     ORGENTITIES_24H = R.ORGENTITIES_24H_SOURCE,
                     ORGENTITIES_FAX = R.ORGENTITIES_FAX_SOURCE,
                     ORGENTITIES_EMAIL = R.ORGENTITIES_EMAIL_SOURCE,
                     ORGENTITIES_EU_OBLIGATIONS = R.ORGENTITIES_EU_OBLIGATIONS_SOURCE,
                     ORGENTITIES_OTHER_CONTACTS = R.ORGENTITIES_OTHER_CONTACTS_SOURCE,
                     ORGENTITIES_URL = R.ORGENTITIES_URL_SOURCE,
                     ORGENTITIES_BLINDED_IDENTIFIER = R.ORGENTITIES_BLINDED_IDENTIFIER_SOURCE,
                     ORGENTITIES_BENCHMARK_GROUPING = R.ORGENTITIES_BENCHMARK_GROUPING_SOURCE,
                     ORGENTITIES_EMAIL_CLIN = R.ORGENTITIES_EMAIL_CLIN_SOURCE,
                     ORGENTITIES_EMAIL_OTHER = R.ORGENTITIES_EMAIL_OTHER_SOURCE,
                     ORGENTITIES_CONTRACT_NO = R.ORGENTITIES_CONTRACT_NO_SOURCE,
                     ORGENTITIES_ROLES_DESCRIPTION = R.ORGENTITIES_ROLES_DESCRIPTION_SOURCE,
                     ORGENTITIES_PRODUCT_FAMILIES = R.ORGENTITIES_PRODUCT_FAMILIES_SOURCE,
                     ORGENTITIES_PRODUCT_DESCRIPTION = R.ORGENTITIES_PRODUCT_DESCRIPTION_SOURCE,
                     ORGENTITIES_STATE = R.ORGENTITIES_STATE_SOURCE,
                     ORGENTITIES_NAME_CLEANED = R.ORGENTITIES_NAME_CLEANED_SOURCE,
                     E2B_IDENTIFIER = R.E2B_IDENTIFIER_SOURCE,
                     E2B_ORGANIZATION = R.E2B_ORGANIZATION_SOURCE,
                     E2B_DEPARTMENT = R.E2B_DEPARTMENT_SOURCE,
                     E2B_TITLE = R.E2B_TITLE_SOURCE,
                     E2B_GIVENNAME = R.E2B_GIVENNAME_SOURCE,
                     E2B_MIDDLENAME = R.E2B_MIDDLENAME_SOURCE,
                     E2B_FAMILYNAME = R.E2B_FAMILYNAME_SOURCE,
                     E2B_STREETADDRESS = R.E2B_STREETADDRESS_SOURCE,
                     E2B_CITY = R.E2B_CITY_SOURCE,
                     E2B_STATE = R.E2B_STATE_SOURCE,
                     E2B_POSTCODE = R.E2B_POSTCODE_SOURCE,
                     E2B_COUNTRYCODE = R.E2B_COUNTRYCODE_SOURCE,
                     E2B_TEL = R.E2B_TEL_SOURCE,
                     E2B_TELEXTENSION = R.E2B_TELEXTENSION_SOURCE,
                     E2B_TELCOUNTRYCODE = R.E2B_TELCOUNTRYCODE_SOURCE,
                     E2B_FAX = R.E2B_FAX_SOURCE,
                     E2B_FAXEXTENSION = R.E2B_FAXEXTENSION_SOURCE,
                     E2B_FAXCOUNTRYCODE = R.E2B_FAXCOUNTRYCODE_SOURCE,
                     E2B_EMAILADDRESS = R.E2B_EMAILADDRESS_SOURCE,
                     E2B_TYPE = R.E2B_TYPE_SOURCE,
                     ORGENTITIES_TYPE = R.ORGENTITIES_TYPE_SOURCE,
                     ORGENTITIES_NAME = R.ORGENTITIES_NAME_SOURCE,
                     ORGENTITIES_ADDRESS = R.ORGENTITIES_ADDRESS_SOURCE,
                     ORGENTITIES_POSTAL = R.ORGENTITIES_POSTAL_SOURCE,
                     ORGENTITIES_CITY = R.ORGENTITIES_CITY_SOURCE,
                     ORGENTITIES_COUNTRY = R.ORGENTITIES_COUNTRY_SOURCE,
                     ORGENTITIES_REP_DESTINATION = R.ORGENTITIES_REP_DESTINATION_SOURCE,
                     PARENT_ID = R.PARENT_ID_SOURCE,
                     COMMENT_ORG = R.COMMENT_ORG_SOURCE,
                     SENDER_LOCAL_CODE = R.SENDER_LOCAL_CODE_SOURCE
                  WHERE ORGENTITIES_ID = l_New_Master_ID
                  AND REVISION = l_Revision;

                  -- Progress workflow - if configured (and if not in update mode)
                  l_InstanceID := GOM_WF_CURRENT_TASK_INST_ID (l_New_Master_ID);

                  IF l_UpdateWorkflow = 1 AND K_PROHALO_COMPLETETASK = 1 AND l_InstanceID IS NOT NULL THEN
                     GOM_COMPLETE_WF_STEP
                     ( 
                        p_WF_Task_Instance_ID => l_InstanceID, 
                        p_Completed_Time => CURRENT_TIMESTAMP,
                        p_Evaluate_Current_Step => 1
                     ); 
                  END IF;

               EXCEPTION
                  WHEN OTHERS THEN 
                     HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_EXT_ENTITIES', K_LL_ERROR, 'Failed to update record ' || l_Master_ID || ' revision ' ||l_Revision || '. ' || SQLERRM);
               END;

               -- Sync. territories and links
               SYNC_TERRITORIES(p_Master_ID => R.MASTER_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);
               SYNC_LINKS(p_Master_ID => R.MASTER_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);
               SYNC_ATTACHMENTS(p_Master_ID => R.MASTER_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);

               -- Recalculate due date
               BEGIN
                  l_DueDate := CALCULATE_WORKFLOW_DUE_DATE(R.MASTER_ID_SOURCE);
                  UPDATE GOM_PROCESS_MASTER SET
                     MASTER_DUEDATE = l_DueDate
                  WHERE MASTER_ID = R.MASTER_ID_SOURCE and current_revision=1;
               END;

               COMMIT;

            END LOOP;

         END IF; 

         --Update last run date in GOM_LV(System Config)
         UPDATE gom_lv
         SET LV_CHARVAL2 = sysdate
         WHERE lv_refid =45 
         AND LV_CHARVAL1 = 'SYNC_EXT_ENTITIES_LAST_RUN_DATE';

      EXCEPTION
         WHEN OTHERS THEN 
            HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_EXT_ENTITIES', K_LL_ERROR, 'Unable to connect to the PROHALO endpoint for ext. entities. ' || SQLERRM);
      END;
   END;

   ------------------------------------------------------------
   PROCEDURE SYNC_REG_INTEL (p_Entity_ID IN NUMBER) IS
   ------------------------------------------------------------

      l_UpdateWorkflow NUMBER := 0;
      l_InstanceID NUMBER;
      l_MasterCreated TIMESTAMP := NULL;
      l_New_Master_ID NUMBER;
      l_last_run_date date;
   -- Get ext. reg intel. data
   BEGIN
      HALO_CTX.SET_CONTEXT ('HALO_ENTITY_ID', p_Entity_ID);

      BEGIN
           select LV_CHARVAL2 
		     into l_last_run_date 
		     from gom_lv 
            where lv_refid = 45 
              and upper(LV_CHARVAL1) = upper('SYNC_REG_INTEL_LAST_RUN_DATE') 
              and upper(LV_CHARVAL3) = upper('ENABLED'); 
         EXCEPTION when no_data_found then
            l_last_run_date:=null;
         END;

      SET_HEADERS(l_last_run_date);
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).NAME := 'territories'; 
      APEX_WEB_SERVICE.G_REQUEST_HEADERS(8).VALUE := k_PROHALO_TerritoriesFilter;
      HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_REG_INTEL', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for reg. intel. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE );

      l_JSON := APEX_WEB_SERVICE.MAKE_REST_REQUEST(
      P_URL => K_REGINTELURL,
      P_HTTP_METHOD => 'GET');   

      IF APEX_WEB_SERVICE.G_STATUS_CODE NOT IN (200, 202) THEN
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_REG_INTEL', K_LL_ERROR, 'Unable to retrieve data from PROHALO endpoint for reg. intel. HTTP error code: ' || APEX_WEB_SERVICE.G_STATUS_CODE );
      ELSE
         INSERT INTO TMP_JSON_IMPORT_PROHALO (DATE_START, JSON_DATA) VALUES (SYSDATE,l_JSON);
         -- Process PROHALO dataset
         FOR R IN 
         (
            SELECT JT.*
            FROM DUAL,
            JSON_TABLE
            (
               l_JSON, '$.items[*]'
               COLUMNS
               (
                  /* Tip: You can generate the format below using a script like this: select COLUMN_NAME || '_SOURCE ' || DATA_TYPE || ' PATH ''$.' || lower(COLUMN_NAME) || ''', ' from all_tab_cols where table_name = 'GOM_WF' */
                  CHILD_ID_SOURCE VARCHAR2 PATH '$.CHILD_ID',
                  CHILD_REVISION_SOURCE VARCHAR2 PATH '$.CHILD_REVISION',
                  SOURCE_SYSTEM_REF_SOURCE VARCHAR2 PATH '$.SOURCE_SYSTEM_REF',
                  MASTER_PRIORITY_SOURCE NUMBER PATH '$.MASTER_PRIORITY',
                  MASTER_CONTENTS_SOURCE CLOB PATH '$.MASTER_CONTENTS',
                  MASTER_PRIORITY_OVERRIDE_SOURCE NUMBER PATH '$.MASTER_PRIORITY_OVERRIDE',
                  MASTER_SUMMARY_SOURCE CLOB PATH '$.MASTER_SUMMARY',
                  MASTER_CREATED_BY_SOURCE VARCHAR2 PATH '$.MASTER_CREATED_BY',
                  MASTER_STATUS_SOURCE NUMBER PATH '$.MASTER_STATUS',
                  MASTER_STATUS_COMMENTS_SOURCE VARCHAR2 PATH '$.MASTER_STATUS_COMMENTS',
                  MASTER_FACTORYLOCKED_SOURCE NUMBER PATH '$.MASTER_FACTORYLOCKED',
                  MASTER_ID_SOURCE NUMBER PATH '$.MASTER_ID',
                  MASTER_ORGENTITY_ID_SOURCE NUMBER PATH '$.MASTER_ORGENTITY_ID',
                  MASTER_PRODUCT_ID_SOURCE NUMBER PATH '$.MASTER_PRODUCT_ID',
                  MASTER_STUDY_ID_SOURCE NUMBER PATH '$.MASTER_STUDY_ID',
                  MASTER_TITLE_SOURCE VARCHAR2 PATH '$.MASTER_TITLE',
                  MASTER_DESCRIPTION_SOURCE VARCHAR2 PATH '$.MASTER_DESCRIPTION',
                  MASTER_WF_ID_SOURCE NUMBER PATH '$.MASTER_WF_ID',
                  MASTER_NOTES_SOURCE VARCHAR2 PATH '$.MASTER_NOTES',
                  MASTER_TYPE_SOURCE NUMBER PATH '$.MASTER_TYPE',
                  MASTER_COREPROCESS_SOURCE NUMBER PATH '$.MASTER_COREPROCESS',
                  MASTER_PARENT_ID_SOURCE NUMBER PATH '$.MASTER_PARENT_ID',
                  MASTER_ORGENTITY_DEST_ID_SOURCE NUMBER PATH '$.MASTER_ORGENTITY_DEST_ID',
                  MASTER_USER_ID_SOURCE VARCHAR2 PATH '$.MASTER_USER_ID',
                  REVISION_SOURCE NUMBER PATH '$.REVISION',
                  CURRENT_REVISION_SOURCE NUMBER PATH '$.CURRENT_REVISION',
                  MASTER_WORKFLOW_COMPLETE_SOURCE NUMBER PATH '$.MASTER_WORKFLOW_COMPLETE',
                  MASTER_URL_SOURCE VARCHAR2 PATH '$.MASTER_URL',
                  MASTER_SNIPPETS_SOURCE VARCHAR2 PATH '$.MASTER_SNIPPETS',
                  MASTER_APPROVED_REVISION_SOURCE NUMBER PATH '$.MASTER_APPROVED_REVISION',
                  MASTER_DEACTIVATED_SOURCE NUMBER PATH '$.MASTER_DEACTIVATED',
                  CHILD_CURRENT_REVISION_SOURCE NUMBER PATH '$.CHILD_CURRENT_REVISION',
                  CHILD_CHAR255_1_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_1',
                  CHILD_CHAR4000_1_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_1',
                  CHILD_DATE_1_SOURCE DATE PATH '$.CHILD_DATE_1',
                  CHILD_TIMESTAMP_1_SOURCE TIMESTAMP(6) PATH '$.CHILD_TIMESTAMP_1',
                  CHILD_CLOB_SOURCE CLOB PATH '$.CHILD_CLOB',
                  CHILD_NUM_1_SOURCE NUMBER PATH '$.CHILD_NUM_1',
                  CHILD_NUM_2_SOURCE NUMBER PATH '$.CHILD_NUM_2',
                  CHILD_NUM_3_SOURCE NUMBER PATH '$.CHILD_NUM_3',
                  CHILD_NUM_4_SOURCE NUMBER PATH '$.CHILD_NUM_4',
                  CHILD_NUM_5_SOURCE NUMBER PATH '$.CHILD_NUM_5',
                  CHILD_NUM_6_SOURCE NUMBER PATH '$.CHILD_NUM_6',
                  CHILD_NUM_7_SOURCE NUMBER PATH '$.CHILD_NUM_7',
                  CHILD_NUM_8_SOURCE NUMBER PATH '$.CHILD_NUM_8',
                  CHILD_NUM_9_SOURCE NUMBER PATH '$.CHILD_NUM_9',
                  CHILD_NUM_10_SOURCE NUMBER PATH '$.CHILD_NUM_10',
                  CHILD_DATE_2_SOURCE DATE PATH '$.CHILD_DATE_2',
                  CHILD_DATE_3_SOURCE DATE PATH '$.CHILD_DATE_3',
                  CHILD_DATE_4_SOURCE DATE PATH '$.CHILD_DATE_4',
                  CHILD_DATE_5_SOURCE DATE PATH '$.CHILD_DATE_5',
                  CHILD_DATE_6_SOURCE DATE PATH '$.CHILD_DATE_6',
                  CHILD_DATE_7_SOURCE DATE PATH '$.CHILD_DATE_7',
                  CHILD_DATE_8_SOURCE DATE PATH '$.CHILD_DATE_8',
                  CHILD_DATE_9_SOURCE DATE PATH '$.CHILD_DATE_9',
                  CHILD_DATE_10_SOURCE DATE PATH '$.CHILD_DATE_10',
                  CHILD_CHAR4000_2_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_2',
                  CHILD_CHAR4000_3_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_3',
                  CHILD_CHAR4000_4_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_4',
                  CHILD_CHAR4000_5_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_5',
                  CHILD_CHAR4000_6_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_6',
                  CHILD_CHAR4000_7_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_7',
                  CHILD_CHAR4000_8_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_8',
                  /* CHILD_CHAR4000_9_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_9', */ -- DISABLED AS THIS IS PART OF CUSTOMER FIELDS (IMPLEMENTATION DETAILS)
                  /* CHILD_CHAR4000_10_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_10', */ -- DISABLED AS THIS IS PART OF CUSTOMER FIELDS (IMPLEMENTATION DETAILS)
                  CHILD_CHAR4000_11_SOURCE VARCHAR2 PATH '$.CHILD_CHAR4000_11',
                  CHILD_TIMESTAMP_2_SOURCE TIMESTAMP(6) PATH '$.CHILD_TIMESTAMP_2',
                  CHILD_TIMESTAMP_3_SOURCE TIMESTAMP(6) PATH '$.CHILD_TIMESTAMP_3',
                  CHILD_TIMESTAMP_4_SOURCE TIMESTAMP(6) PATH '$.CHILD_TIMESTAMP_4',
                  PAGE_ID_SOURCE VARCHAR2 PATH '$.PAGE_ID',
                  CHILD_CHAR255_2_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_2',
                  CHILD_CHAR255_3_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_3',
                  CHILD_CHAR255_4_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_4',
                  CHILD_CHAR255_5_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_5',
                  CHILD_CHAR255_6_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_6',
                  CHILD_CHAR255_7_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_7',
                  CHILD_CHAR255_8_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_8',
                  CHILD_CHAR255_9_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_9',
                  CHILD_CHAR255_10_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_10',
                  CHILD_CHAR255_11_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_11',
                  CHILD_CHAR255_12_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_12',
                  CHILD_CHAR255_13_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_13',
                  CHILD_CHAR255_14_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_14',
                  CHILD_CHAR255_15_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_15',
                  CHILD_NUM_11_SOURCE NUMBER PATH '$.CHILD_NUM_11',
                  CHILD_NUM_12_SOURCE NUMBER PATH '$.CHILD_NUM_12',
                  CHILD_NUM_13_SOURCE NUMBER PATH '$.CHILD_NUM_13',
                  CHILD_NUM_14_SOURCE NUMBER PATH '$.CHILD_NUM_14',
                  CHILD_NUM_15_SOURCE NUMBER PATH '$.CHILD_NUM_15',
                  CHILD_NUM_16_SOURCE NUMBER PATH '$.CHILD_NUM_16',
                  CHILD_NUM_17_SOURCE NUMBER PATH '$.CHILD_NUM_17',
                  CHILD_NUM_18_SOURCE NUMBER PATH '$.CHILD_NUM_18',
                  CHILD_NUM_19_SOURCE NUMBER PATH '$.CHILD_NUM_19',
                  CHILD_NUM_20_SOURCE NUMBER PATH '$.CHILD_NUM_20',
                  CHILD_NUM_21_SOURCE NUMBER PATH '$.CHILD_NUM_21',
                  CHILD_NUM_22_SOURCE NUMBER PATH '$.CHILD_NUM_22',
                  CHILD_NUM_23_SOURCE NUMBER PATH '$.CHILD_NUM_23',
                  CHILD_NUM_24_SOURCE NUMBER PATH '$.CHILD_NUM_24',
                  CHILD_NUM_25_SOURCE NUMBER PATH '$.CHILD_NUM_25',
                  CHILD_NUM_26_SOURCE NUMBER PATH '$.CHILD_NUM_26',
                  CHILD_NUM_27_SOURCE NUMBER PATH '$.CHILD_NUM_27',
                  CHILD_NUM_28_SOURCE NUMBER PATH '$.CHILD_NUM_28',
                  CHILD_NUM_29_SOURCE NUMBER PATH '$.CHILD_NUM_29',
                  CHILD_NUM_30_SOURCE NUMBER PATH '$.CHILD_NUM_30',
                  CHILD_NUM_31_SOURCE NUMBER PATH '$.CHILD_NUM_31',
                  CHILD_CLOB_1_SOURCE CLOB PATH '$.CHILD_CLOB_1',
                  CHILD_CLOB_2_SOURCE CLOB PATH '$.CHILD_CLOB_2',
                  CHILD_CHAR255_16_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_16',
                  CHILD_CHAR255_17_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_17',
                  CHILD_CHAR255_18_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_18',
                  CHILD_CHAR255_19_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_19',
                  CHILD_CHAR255_20_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_20',
                  CHILD_CHAR255_21_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_21',
                  CHILD_CHAR255_22_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_22',
                  CHILD_CHAR255_23_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_23',
                  CHILD_CHAR255_24_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_24',
                  CHILD_CHAR255_25_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_25',
                  CHILD_CHAR255_26_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_26',
                  CHILD_CHAR255_27_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_27',
                  CHILD_CHAR255_28_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_28',
                  CHILD_CHAR255_30_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_30',
                  CHILD_CHAR255_31_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_31',
                  CHILD_CHAR255_32_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_32',
                  CHILD_CHAR255_33_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_33',
                  CHILD_CHAR255_34_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_34',
                  CHILD_CHAR255_35_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_35',
                  CHILD_CHAR255_36_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_36',
                  CHILD_CHAR255_37_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_37',
                  CHILD_CHAR255_38_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_38',
                  CHILD_CHAR255_40_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_40',
                  CHILD_CHAR255_29_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_29',
                  CHILD_CHAR255_39_SOURCE VARCHAR2 PATH '$.CHILD_CHAR255_39',
                  MASTER_CREATETIME_SOURCE VARCHAR2 PATH '$.MASTER_CREATETIME'              
               )
            ) AS "JT"
         ) 
         LOOP
            GOM_WRITE_LOG('master_id source: ' || R.MASTER_ID_SOURCE || ' r.master_createtime_source: ' || R.MASTER_CREATETIME_SOURCE);

            -- Process row / entity (max is used to avoid error if record do not exist)
            SELECT COUNT(1), MAX(REVISION), MAX(MASTER_CREATETIME), MAX(MASTER_ID)
            INTO   L_EXISTS, l_Revision, l_MasterCreated, l_New_Master_ID
            FROM   GOM_PROCESS_MASTER M
            WHERE  SOURCE_SYSTEM_REF = TO_CHAR(R.MASTER_ID_SOURCE)
            AND    CURRENT_REVISION = 1;

            -- Update mode - skip workflow logic and just update data
            IF K_PROHALO_OVERRIDE = 1 AND L_EXISTS > 0 THEN
               NULL;

               -- PROHALO is not updated since last transfer > Skip

            ELSIF 
               TO_TIMESTAMP(R.MASTER_CREATETIME_SOURCE, 'YYYY-MM-DD HH24:MI:SS') <= l_MasterCreated THEN
               GOM_WRITE_LOG('master_id source: ' || R.MASTER_ID_SOURCE || ' r.master_createtime_source: '||R.MASTER_CREATETIME_SOURCE||' <= l_MasterCreated: '||l_MasterCreated);
               CONTINUE;

            -- Workflow tasks - Record exists and workflow is completed --> Upversion
            ELSIF L_EXISTS = 1 AND GOM_WF_CURRENT_TASK_ID(l_New_Master_ID) IS NULL AND TO_TIMESTAMP(R.MASTER_CREATETIME_SOURCE, 'YYYY-MM-DD HH24:MI:SS') > l_MasterCreated THEN 
               GOM_WRITE_LOG('master_id source: ' || R.MASTER_ID_SOURCE || ' GOM_WF_CURRENT_TASK_ID(r.master_id_source): '||GOM_WF_CURRENT_TASK_ID(R.MASTER_ID_SOURCE) || ' r.master_createtime_source: '||R.MASTER_CREATETIME_SOURCE||' l_MasterCreated: '||l_MasterCreated);

               GOM_RESTART_WORKFLOW(P_MASTER_WF_ID => R.MASTER_WF_ID_SOURCE, p_Master_ID => l_New_Master_ID, P_NEW_REVISION => l_Revision);  
               l_Master_ID := l_New_Master_ID;
               l_UpdateWorkflow := 1;

            -- Record already exists, revisions are aligned and workflow is not complete --> Complete workflow and upversion
            ELSIF L_EXISTS = 1 AND GOM_WF_CURRENT_TASK_ID(l_New_Master_ID) IS NOT NULL THEN 
               GOM_WRITE_LOG('master_id source: ' || R.MASTER_ID_SOURCE || ' GOM_WF_CURRENT_TASK_ID(r.master_id_source): '||GOM_WF_CURRENT_TASK_ID(R.MASTER_ID_SOURCE));

               GOM_COMPLETE_WF_STEP (p_wf_task_instance_id => GOM_WF_CURRENT_TASK_INST_ID(l_New_Master_ID), p_completed_time => current_timestamp);
               GOM_RESTART_WORKFLOW(p_master_wf_id => r.master_wf_id_source, p_master_id => l_New_Master_ID, p_new_revision => l_revision);

               l_Master_ID := l_New_Master_ID;
               l_UpdateWorkflow := 1;

            ELSIF R.MASTER_DEACTIVATED_SOURCE = 1 THEN
               -- Not in target environment and already deleted > Skip / do nothing
               GOM_WRITE_LOG('master_id source: ' || R.MASTER_ID_SOURCE ||' r.MASTER_DEACTIVATED_SOURCE: '||R.MASTER_DEACTIVATED_SOURCE);
               CONTINUE;    

            ELSIF L_EXISTS = 0 THEN
                  -- Record does not exist - create base record (obs, this also creates gom_orgentities)
               GOM_CREATE_NEW_RECORD
               (
                  P_WF_COREPROCESS   => R.MASTER_COREPROCESS_SOURCE,
                  P_TITLE            => R.MASTER_TITLE_SOURCE,
                  P_WF_ID            => R.MASTER_WF_ID_SOURCE,
                  P_NEW_RECORD       => l_New_Master_ID,
                  P_TAG              => 'PROHALO MASTER DATA',
                  P_SOURCE_ID        => R.MASTER_ID_SOURCE -- We use this to "override" the normal creation of a sequenced master_id
               );

               GOM_WRITE_LOG('master_id: ' || l_New_Master_ID);

               -- Create new child form if not already available (this can be created by the above call, if configured in the workflow)
               SELECT COUNT(1)
               INTO   l_DetailedFormExists 
               FROM   GOM_PROCESS_CHILD 
               WHERE  CHILD_ID = l_New_Master_ID
               AND    PAGE_ID = R.PAGE_ID_SOURCE
               AND    CHILD_REVISION = 1;

               IF l_DetailedFormExists = 0 THEN
                  GOM_CREATE_CHILD_RECORD (p_Child_Revision => 1, p_Child_ID => l_New_Master_ID, p_Page_ID => R.PAGE_ID_SOURCE);
               END IF;

               l_Revision := 1;
               l_UpdateWorkflow := 1;
               l_Master_ID := l_New_Master_ID;

            END IF;

            -- Now, populate data in the new/updated record
            BEGIN
               GOM_WRITE_LOG ('master_id source: ' || R.MASTER_ID_SOURCE || ' r.MASTER_NOTES_SOURCE: '|| R.MASTER_NOTES_SOURCE ||' l_revision: ' || l_Revision );
               UPDATE GOM_PROCESS_MASTER SET 
                  SOURCE_SYSTEM_REF = R.MASTER_ID_SOURCE,
                  MASTER_PRIORITY = R.MASTER_PRIORITY_SOURCE,
                  MASTER_CONTENTS = R.MASTER_CONTENTS_SOURCE,
                  MASTER_PRIORITY_OVERRIDE = R.MASTER_PRIORITY_OVERRIDE_SOURCE,
                  MASTER_SUMMARY = R.MASTER_SUMMARY_SOURCE,
                  MASTER_CREATED_BY = 'GRIP_DATA',
                  MASTER_STATUS = R.MASTER_STATUS_SOURCE,
                  MASTER_STATUS_COMMENTS = R.MASTER_STATUS_COMMENTS_SOURCE,
                  MASTER_FACTORYLOCKED = 1,
                  MASTER_ORGENTITY_ID = K_PROHALO_TENANT_ORG,
                  MASTER_TITLE = R.MASTER_TITLE_SOURCE,
                  MASTER_DESCRIPTION = R.MASTER_DESCRIPTION_SOURCE,
                  MASTER_WF_ID = R.MASTER_WF_ID_SOURCE,
                  MASTER_NOTES = R.MASTER_NOTES_SOURCE,
                  MASTER_TYPE = R.MASTER_TYPE_SOURCE,
                  MASTER_COREPROCESS = R.MASTER_COREPROCESS_SOURCE,
                  MASTER_PARENT_ID = NULL,
                  MASTER_ORGENTITY_DEST_ID = (SELECT MASTER_ID FROM GOM_PROCESS_MASTER WHERE SOURCE_SYSTEM_REF=TO_CHAR(R.MASTER_ORGENTITY_DEST_ID_SOURCE) AND CURRENT_REVISION=1),
                  MASTER_USER_ID = NULL,
                  MASTER_URL = R.MASTER_URL_SOURCE,
                  MASTER_DEACTIVATED = R.MASTER_DEACTIVATED_SOURCE
                  WHERE MASTER_ID = l_New_Master_ID
                  AND REVISION = l_Revision;

               GOM_WRITE_LOG('CHILD_ID_SOURCE: ' || R.CHILD_ID_SOURCE ||' l_revision: ' || l_Revision|| ' R.CHILD_DATE_1_SOURCE: '||R.CHILD_DATE_1_SOURCE || ' R.CHILD_CHAR255_1_SOURCE: '||R.CHILD_CHAR255_1_SOURCE||' R.CHILD_CHAR4000_1_SOURCE: '|| R.CHILD_CHAR4000_1_SOURCE);
               UPDATE GOM_PROCESS_CHILD SET 
                  CHILD_CURRENT_REVISION = R.CHILD_CURRENT_REVISION_SOURCE,
                  CHILD_CHAR255_1 = R.CHILD_CHAR255_1_SOURCE,
                  CHILD_CHAR4000_1 = R.CHILD_CHAR4000_1_SOURCE,
                  CHILD_DATE_1 = R.CHILD_DATE_1_SOURCE,
                  CHILD_TIMESTAMP_1 = R.CHILD_TIMESTAMP_1_SOURCE,
                  CHILD_CLOB = R.CHILD_CLOB_SOURCE,
                  CHILD_NUM_1 = R.CHILD_NUM_1_SOURCE,
                  CHILD_NUM_2 = R.CHILD_NUM_2_SOURCE,
                  CHILD_NUM_3 = R.CHILD_NUM_3_SOURCE,
                  CHILD_NUM_4 = R.CHILD_NUM_4_SOURCE,
                  CHILD_NUM_5 = R.CHILD_NUM_5_SOURCE,
                  CHILD_NUM_6 = R.CHILD_NUM_6_SOURCE,
                  CHILD_NUM_7 = R.CHILD_NUM_7_SOURCE,
                  CHILD_NUM_8 = R.CHILD_NUM_8_SOURCE,
                  CHILD_NUM_9 = R.CHILD_NUM_9_SOURCE,
                  CHILD_NUM_10 = R.CHILD_NUM_10_SOURCE,
                  CHILD_DATE_2 = R.CHILD_DATE_2_SOURCE,
                  CHILD_DATE_3 = R.CHILD_DATE_3_SOURCE,
                  CHILD_DATE_4 = R.CHILD_DATE_4_SOURCE,
                  CHILD_DATE_5 = R.CHILD_DATE_5_SOURCE,
                  CHILD_DATE_6 = R.CHILD_DATE_6_SOURCE,
                  CHILD_DATE_7 = R.CHILD_DATE_7_SOURCE,
                  CHILD_DATE_8 = R.CHILD_DATE_8_SOURCE,
                  CHILD_DATE_9 = R.CHILD_DATE_9_SOURCE,
                  CHILD_DATE_10 = R.CHILD_DATE_10_SOURCE,
                  CHILD_CHAR4000_2 = R.CHILD_CHAR4000_2_SOURCE,
                  CHILD_CHAR4000_3 = R.CHILD_CHAR4000_3_SOURCE,
                  CHILD_CHAR4000_4 = R.CHILD_CHAR4000_4_SOURCE,
                  CHILD_CHAR4000_5 = R.CHILD_CHAR4000_5_SOURCE,
                  CHILD_CHAR4000_6 = R.CHILD_CHAR4000_6_SOURCE,
                  CHILD_CHAR4000_7 = R.CHILD_CHAR4000_7_SOURCE,
                  CHILD_CHAR4000_8 = R.CHILD_CHAR4000_8_SOURCE,
                  /* CHILD_CHAR4000_9 = R.CHILD_CHAR4000_9_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  /* CHILD_CHAR4000_10 = R.CHILD_CHAR4000_10_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_CHAR4000_11 = R.CHILD_CHAR4000_11_SOURCE,
                  CHILD_TIMESTAMP_2 = R.CHILD_TIMESTAMP_2_SOURCE,
                  CHILD_TIMESTAMP_3 = R.CHILD_TIMESTAMP_3_SOURCE,
                  CHILD_TIMESTAMP_4 = R.CHILD_TIMESTAMP_4_SOURCE,
                  PAGE_ID = R.PAGE_ID_SOURCE,
                  CHILD_CHAR255_2 = R.CHILD_CHAR255_2_SOURCE,
                  CHILD_CHAR255_3 = R.CHILD_CHAR255_3_SOURCE,
                  /* CHILD_CHAR255_4 = R.CHILD_CHAR255_4_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_CHAR255_5 = R.CHILD_CHAR255_5_SOURCE,
                  CHILD_CHAR255_6 = R.CHILD_CHAR255_6_SOURCE,
                  CHILD_CHAR255_7 = R.CHILD_CHAR255_7_SOURCE,
                  CHILD_CHAR255_8 = R.CHILD_CHAR255_8_SOURCE,
                  /* CHILD_CHAR255_9 = R.CHILD_CHAR255_9_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_CHAR255_10 = R.CHILD_CHAR255_10_SOURCE,
                  CHILD_CHAR255_11 = R.CHILD_CHAR255_11_SOURCE,
                  CHILD_CHAR255_12 = R.CHILD_CHAR255_12_SOURCE,
                  CHILD_CHAR255_13 = R.CHILD_CHAR255_13_SOURCE,
                  CHILD_CHAR255_14 = R.CHILD_CHAR255_14_SOURCE,
                  CHILD_CHAR255_15 = R.CHILD_CHAR255_15_SOURCE,
                  CHILD_NUM_11 = R.CHILD_NUM_11_SOURCE,
                  CHILD_NUM_12 = R.CHILD_NUM_12_SOURCE,
                  CHILD_NUM_13 = R.CHILD_NUM_13_SOURCE,
                  CHILD_NUM_14 = R.CHILD_NUM_14_SOURCE,
                  CHILD_NUM_15 = R.CHILD_NUM_15_SOURCE,
                  CHILD_NUM_16 = R.CHILD_NUM_16_SOURCE,
                  CHILD_NUM_17 = R.CHILD_NUM_17_SOURCE,
                  CHILD_NUM_18 = R.CHILD_NUM_18_SOURCE,
                  CHILD_NUM_19 = R.CHILD_NUM_19_SOURCE,
                  CHILD_NUM_20 = R.CHILD_NUM_20_SOURCE,
                  CHILD_NUM_21 = R.CHILD_NUM_21_SOURCE,
                  CHILD_NUM_22 = R.CHILD_NUM_22_SOURCE,
                  CHILD_NUM_23 = R.CHILD_NUM_23_SOURCE,
                  CHILD_NUM_24 = R.CHILD_NUM_24_SOURCE,
                  CHILD_NUM_25 = R.CHILD_NUM_25_SOURCE,
                  CHILD_NUM_26 = R.CHILD_NUM_26_SOURCE,
                  CHILD_NUM_27 = R.CHILD_NUM_27_SOURCE,
                  CHILD_NUM_28 = R.CHILD_NUM_28_SOURCE,
                  CHILD_NUM_29 = R.CHILD_NUM_29_SOURCE,
                  /* CHILD_NUM_30 = R.CHILD_NUM_30_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_NUM_31 = R.CHILD_NUM_31_SOURCE,
                  CHILD_CLOB_1 = R.CHILD_CLOB_1_SOURCE,
                  CHILD_CLOB_2 = R.CHILD_CLOB_2_SOURCE,
                  CHILD_CHAR255_16 = R.CHILD_CHAR255_16_SOURCE,
                  CHILD_CHAR255_17 = R.CHILD_CHAR255_17_SOURCE,
                  CHILD_CHAR255_18 = R.CHILD_CHAR255_18_SOURCE,
                  CHILD_CHAR255_19 = R.CHILD_CHAR255_19_SOURCE,
                  CHILD_CHAR255_20 = R.CHILD_CHAR255_20_SOURCE,
                  CHILD_CHAR255_21 = R.CHILD_CHAR255_21_SOURCE,
                  CHILD_CHAR255_22 = R.CHILD_CHAR255_22_SOURCE,
                  CHILD_CHAR255_23 = R.CHILD_CHAR255_23_SOURCE,
                  CHILD_CHAR255_24 = R.CHILD_CHAR255_24_SOURCE,
                  CHILD_CHAR255_25 = R.CHILD_CHAR255_25_SOURCE,
                  CHILD_CHAR255_26 = R.CHILD_CHAR255_26_SOURCE,
                  CHILD_CHAR255_27 = R.CHILD_CHAR255_27_SOURCE,
                  CHILD_CHAR255_28 = R.CHILD_CHAR255_28_SOURCE,
                  CHILD_CHAR255_30 = R.CHILD_CHAR255_30_SOURCE,
                  CHILD_CHAR255_31 = R.CHILD_CHAR255_31_SOURCE,
                  CHILD_CHAR255_32 = R.CHILD_CHAR255_32_SOURCE,
                  CHILD_CHAR255_33 = R.CHILD_CHAR255_33_SOURCE,
                  /* CHILD_CHAR255_34 = R.CHILD_CHAR255_34_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_CHAR255_35 = R.CHILD_CHAR255_35_SOURCE,
                  CHILD_CHAR255_36 = R.CHILD_CHAR255_36_SOURCE,
                  /* CHILD_CHAR255_37 = R.CHILD_CHAR255_37_SOURCE, */ -- Disabled as this is part of customer fields (Implementation details)
                  CHILD_CHAR255_38 = R.CHILD_CHAR255_38_SOURCE,
                  CHILD_CHAR255_40 = R.CHILD_CHAR255_40_SOURCE,
                  CHILD_CHAR255_29 = R.CHILD_CHAR255_29_SOURCE,
                  CHILD_CHAR255_39 = R.CHILD_CHAR255_39_SOURCE
               WHERE CHILD_ID = l_New_Master_ID
               AND CHILD_REVISION = l_Revision;

               --                        IF R.MASTER_DEACTIVATED_SOURCE = 1 THEN
               --                        UPDATE GOM_PROCESS_MASTER SET MASTER_WORKFLOW_COMPLETE=1 WHERE MASTER_ID = l_New_Master_ID AND REVISION = l_revision;
               --                        UPDATE GOM_WF_TASK_INSTANCE SET WF_TASK_INSTANCE_COMPLETED=1, WF_TASK_INSTANCE_COMPLETEDTIME=CURRENT_TIMESTAMP, WF_TASK_INSTANCE_WFCOMPLETE=1 where WF_TASK_INSTANCE_ID=GOM_WF_CURRENT_TASK_INST_ID(l_New_Master_ID);
               --                        END IF;

               -- Sync. territories and links
               SYNC_TERRITORIES(p_Master_ID => R.CHILD_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);
               SYNC_LINKS(p_Master_ID => R.CHILD_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);
               SYNC_ATTACHMENTS(p_Master_ID => R.CHILD_ID_SOURCE, p_Revision => l_Revision, p_Entity_ID => p_Entity_ID, p_Target_Master_ID => l_New_Master_ID);

               -- Progress workflow - if configured (and if not in update mode)
               l_InstanceID := GOM_WF_CURRENT_TASK_INST_ID(l_New_Master_ID);

               IF l_UpdateWorkflow = 1 AND K_PROHALO_COMPLETETASK = 1 AND l_InstanceID IS NOT NULL THEN
                  GOM_COMPLETE_WF_STEP (p_WF_Task_Instance_ID => l_InstanceID, p_Completed_Time => CURRENT_TIMESTAMP, p_Evaluate_Current_Step => 1); 

                  -- Recalculate due date
                  BEGIN
                     l_DueDate := CALCULATE_WORKFLOW_DUE_DATE(l_New_Master_ID);
                     UPDATE GOM_PROCESS_MASTER SET MASTER_DUEDATE = l_DueDate WHERE MASTER_ID = l_New_Master_ID and current_revision=1;
                  END;

               END IF;

            EXCEPTION
               WHEN OTHERS THEN 
                  HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_REG_INTEL', K_LL_ERROR, 'Failed to update record ' || l_Master_ID || ' revision ' ||l_Revision || '. ' || SQLERRM);
            END;

            COMMIT;

         END LOOP;

      END IF; 

     UPDATE gom_lv
        SET LV_CHARVAL2 = sysdate
      WHERE lv_refid =45 
        AND LV_CHARVAL1 = 'SYNC_REG_INTEL_LAST_RUN_DATE';
   EXCEPTION
      WHEN OTHERS THEN 
         HALO_DB_LOGGER.WRITE_LOG (K_MODULE_NAME, K_USER_NAME, K_PACKAGE_NAME, 'SYNC_REG_INTEL', K_LL_ERROR, 'Unable to connect to the PROHALO endpoint for reg. intel. ' || SQLERRM || ' ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
   END;
END;
/

