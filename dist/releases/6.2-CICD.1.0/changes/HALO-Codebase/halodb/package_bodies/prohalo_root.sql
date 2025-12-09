-- liquibase formatted sql
-- changeset HALODB:1764282432259 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\prohalo_root.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/prohalo_root.sql:null:a6a6574c9928bb371f6150f681d234f9936353c0:create

create or replace package body halodb.prohalo_root is
/******************************************************************************
   NAME:       PROHALO_ROOT OLTP branch
   PURPOSE:    Global multitenant configuration and authentication
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.22       2025/11/21  jd         16. HLP-15575: revert changes to create entity procedure
   2.21       2025/09/23  lomaxd     15. Default timestamp applied for when authentication is disabled.
   2.2        2024/09/21  lomaxd     14. HLP-6688: Added new internal Authentication for Mart/ETL.
   2.1        2024/08/21  lomaxd     13. Updated to be shared with the Mart.
   2.01       2024/04/26  lomaxd     12. Use CURRENT_DATE instead of CURRENT_TIMESTAMP to drop timezone for comparison.
   2.0        2024/04/08  lomaxd     11. Renamed GET_ROOT_ENTITY to GET_ROOT_ORG to avoid confusion.
   1.9        2024/02/09  jd         10. Update CREATE_NEW_ENTITY and INITIALIZE_ENTITIES - insert new entity admin to GOM_USER_ENTITIES, entity specific inserts for ADMIN user into various user tables
   1.8        2024/01/23  lomaxd      9. Added GET_ROOT_ENTITY to get the Root Org ID per Tenant the proper way.
   1.7        2024/01/10  lomaxd      8. Added constant k_AUTHENTICATION_DISABLED for debugging.
   1.6        2023/12/20  lomaxd      7. Added API_AUTHENTICATE.
   1.5        2023/11/20  jd          6. Use CONFIG_LOAD procedures for copying the entity specific configuration
   1.4        2023/11/10  jd          5. Added INITIALIZE_ENTITIES
   1.3        2023/11/08  lomaxd      4. BUGFIX: Cant call DBMS_SESSION.SET_CONTEXT ('halo_ctx'.... must call HALO.HALO_CTX.SET_CONTEXT
   1.2        2023/10/26  jd          3. Added CREATE_NEW_ENTITY
   1.1        2023/10/10  lomaxd      2. Added POPULATE_TENANTS.
   1.0        2023/09/27  lomaxd      1. Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

    procedure log_trace (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_trace, p_logtext);
    end log_trace;

    procedure set_context (
        p_name  in varchar2,
        p_value in varchar2
    ) is
    begin
      -- Authenticate a session from HALO into HALODB
      --DBMS_SESSION.SET_CONTEXT('halo_ctx', p_name);
        halo.halo_ctx.set_context(p_name, p_value);
    end set_context;

    procedure set_halo_entity_id (
        p_value in varchar2
    ) is
    begin
        set_context('halo_entity_id', p_value);
    end set_halo_entity_id;

    procedure set_halo_user_ctx is
        v_user_entity_id number;
    begin
        select
            entity_id
        into v_user_entity_id
        from
            gom_users
        where
            upper(user_login_id) = upper(v('APP_USER'))
        fetch first row only;      
      --DBMS_SESSION.SET_CONTEXT ('halo_ctx', 'halo_entity_id', v_user_entity_id);
        set_halo_entity_id(v_user_entity_id);
    end set_halo_user_ctx;

   -- *************************************************** MAIN CODE ***************************************************

    procedure regenerate_views (
        p_pattern in varchar2
    ) is
        v_sql_view   clob;
        v_count      number;
        v_entity_col number;
        v_line       varchar2(4000 char);
    begin
        log_debug('REGENERATE_VIEWS', 'BEGIN');
        for c_tbl in (
            select
                t.owner,
                t.table_name
            from
                all_tables t
            where
                    t.owner = k_user_name
                and upper(t.table_name) like upper(trim(nvl(p_pattern, '%')))
                and t.table_name not like 'HALO_DB_LOG%'
                and t.table_name not like '%$%'
                and t.table_name not like '%BAK%'
                and t.table_name not like '%_DELETE_LOG'
                and t.table_name not like '%_LOAD'
                and t.table_name not like 'ZZ%'
                and t.table_name not like 'VW%'
                and t.table_name not in ( 'GOM_LV' )  -- Exclusion list!
         -- It might be possible to make a subquery which checks for:
         -- Views which dont exist (easy, done)
         -- Views which are broken (tricky?)
         -- Views which are out of sync / missing columns (complex!)
   --      AND NOT EXISTS
   --      (
   --         -- Not generated (comment this block out to regenerate and replace)
   --         SELECT 1
   --         FROM   ALL_VIEWS V
   --         WHERE  V.OWNER = k_USER_NAME
   --         AND    V.VIEW_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a physical table, or view, in HALO
   --         SELECT 1
   --         FROM   ALL_TABLES T2
   --         WHERE  T2.OWNER = 'HALO'
   --         AND    T2.TABLE_NAME = T.TABLE_NAME
   --      )
   --      AND NOT EXISTS
   --      (
   --         -- Not a synonym of the same name as the new view, in HALO
   --         SELECT 1
   --         FROM   ALL_SYNONYMS S
   --         WHERE  S.OWNER = 'HALO'
   --         AND    S.SYNONYM_NAME = 'VW_' || T.TABLE_NAME
   --      )
   --      AND EXISTS
   --      (
   --         -- Table has an ENTITY_ID column
   --         SELECT 1
   --         FROM   ALL_TAB_COLS AC2
   --         WHERE  AC2.OWNER = T.OWNER
   --         AND    AC2.TABLE_NAME = T.TABLE_NAME     
   --         AND    AC2.COLUMN_NAME = 'ENTITY_ID'
   --      )
   --   AND EXISTS
   --   (
   --      SELECT 1
   --      FROM   ALL_VIEWS V
   --      JOIN   ALL_TAB_COLS C ON V.OWNER = C.OWNER AND V.VIEW_NAME = C.TABLE_NAME
   --      WHERE  T.OWNER = V.OWNER
   --      AND    'VW_' || T.TABLE_NAME = V.VIEW_NAME
   --      AND    V.VIEW_NAME LIKE 'VW_%'
   --      AND    C.COLUMN_NAME LIKE '%$%'
   --   )
            group by
                t.owner,
                t.table_name
            order by
                t.owner,
                t.table_name
        ) loop
            log_info('REGENERATE_VIEWS', 'Generating View for table: ' || c_tbl.table_name);

         -- Init CLOB
            v_sql_view := 'CREATE OR REPLACE FORCE VIEW '
                          || k_user_name
                          || '.VW_'
                          || c_tbl.table_name
                          || chr(13)
                          || chr(10)
                          || '( '
                          || chr(13)
                          || chr(10);

         -- Append all of the columns
            v_count := 0;
            v_entity_col := 0;
            for c_col in (
                select
                    c.column_name as squirrel_nut
                from
                    all_tab_cols c
                where
                        c.owner = c_tbl.owner
                    and c.table_name = c_tbl.table_name
                    and nvl(
                        upper(trim(c.hidden_column)),
                        'NO'
                    ) <> 'YES'
                    and c.column_name not like '%$%'
            --AND    C.COLUMN_NAME NOT IN ('')   -- ENTITY_ID must be included for detection below
                order by
                    c.column_id
            ) loop
                v_count := v_count + 1;
                if c_col.squirrel_nut = 'ENTITY_ID' then
                    v_entity_col := 1;
                else
                    if v_count > 1 then
                        v_line := ', '
                                  || chr(13)
                                  || chr(10)
                                  || '"'
                                  || c_col.squirrel_nut
                                  || '"';
                    else
                        v_line := chr(13)
                                  || chr(10)
                                  || '"'
                                  || c_col.squirrel_nut
                                  || '"';
                    end if;

                    dbms_lob.writeappend(v_sql_view,
                                         length(v_line),
                                         v_line);
                end if;

            end loop;

            v_line := chr(13)
                      || chr(10)
                      || ') '
                      || chr(13)
                      || chr(10)
                      || 'AS '
                      || chr(13)
                      || chr(10)
                      || 'SELECT '
                      || chr(13)
                      || chr(10);

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);

         -- Append all of the columns
            v_count := 0;
            for c_col in (
                select
                    c.column_name as squirrel_nut
                from
                    all_tab_cols c
                where
                        c.owner = c_tbl.owner
                    and c.table_name = c_tbl.table_name
                    and nvl(
                        upper(trim(c.hidden_column)),
                        'NO'
                    ) <> 'YES'
                    and c.column_name not like '%$%'
            --AND    C.COLUMN_NAME NOT IN ('')   -- ENTITY_ID must be included for detection below
                order by
                    c.column_id
            ) loop
                v_count := v_count + 1;
                if c_col.squirrel_nut = 'ENTITY_ID' then
                    null;  -- Skip
                else
                    if v_count > 1 then
                        v_line := ', '
                                  || chr(13)
                                  || chr(10)
                                  || '"'
                                  || c_col.squirrel_nut
                                  || '"';
                    else
                        v_line := chr(13)
                                  || chr(10)
                                  || '"'
                                  || c_col.squirrel_nut
                                  || '"';
                    end if;

                    dbms_lob.writeappend(v_sql_view,
                                         length(v_line),
                                         v_line);
                end if;

            end loop;

            v_line := chr(13)
                      || chr(10)
                      || 'FROM   '
                      || k_user_name
                      || '.'
                      || c_tbl.table_name
                      || ' SRC ';

            if v_entity_col > 0 then
                v_line := v_line
                          || chr(13)
                          || chr(10)
                          || 'WHERE  SRC.ENTITY_ID = 1 '
                          || chr(13)
                          || chr(10)
                          || 'OR     SRC.ENTITY_ID = SYS_CONTEXT (''halo_ctx'', ''HALO_ENTITY_ID'')';
            end if;

            dbms_lob.writeappend(v_sql_view,
                                 length(v_line),
                                 v_line);

         -- Create View
            dbms_output.put_line(v_sql_view);
            log_debug('REGENERATE_VIEWS', 'SQL to create view: ' || v_sql_view);
            execute immediate ( v_sql_view );

         -- Create Synonym in HALO, pointing to the view in HALODB
            log_info('REGENERATE_VIEWS', 'Creating Synonym for view: '
                                         || k_user_name
                                         || '.VW_'
                                         || c_tbl.table_name);
            execute immediate ( 'CREATE OR REPLACE SYNONYM HALO.'
                                || c_tbl.table_name
                                || ' FOR '
                                || k_user_name
                                || '.VW_'
                                || c_tbl.table_name || '' );

         -- Grant permissions for HALO to see the view only
            log_info('REGENERATE_VIEWS', 'Granting privileges on: '
                                         || k_user_name
                                         || '.VW_'
                                         || c_tbl.table_name);
            execute immediate ( 'GRANT DELETE, INSERT, SELECT, UPDATE ON '
                                || k_user_name
                                || '.VW_'
                                || c_tbl.table_name || ' TO HALO' );

        end loop;

        log_debug('REGENERATE_VIEWS', 'END');
    exception
        when others then
         -- Log Error
            log_error('REGENERATE_VIEWS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end regenerate_views;

   -- Wrapper
    procedure regenerate_views is
    begin
        regenerate_views(p_pattern => null);
    end regenerate_views;

    procedure populate_entity_id (
        p_table_pattern in varchar2,
        p_from          in number,
        p_to            in number
    ) is
    begin
        for c_tbl in (
            select
                t.table_name
            from
                     user_tables t
                join user_tab_cols tc on t.table_name = tc.table_name
            where
                upper(t.table_name) like p_table_pattern
                and tc.column_name = 'ENTITY_ID'
                and t.table_name not like 'HALO_DB_LOG%'
                and t.table_name not like '%$%'
                and t.table_name not like '%BAK%'
                and t.table_name not like '%_DELETE_LOG'
                and t.table_name not like '%_LOAD'
                and t.table_name not like 'ZZ%'
                and t.table_name not like 'VW%'
            order by
                t.table_name
        ) loop
            halo_db_util.disable_tbl_triggers(c_tbl.table_name);
            if p_from is not null then
            -- p_From is set
                halo_db_util.exec_no_err_commit(k_module_name,
                                                k_package_name,
                                                'SET_ENTITY_ID',
                                                'UPDATE '
                                                || c_tbl.table_name
                                                || ' TGT SET TGT.ENTITY_ID = '
                                                || to_char(nvl(p_to, k_default_entity_id))
                                                || ' WHERE NVL(TGT.ENTITY_ID, '
                                                || to_char(p_from)
                                                || ') = '
                                                || to_char(p_from)
                                                || ';');

            else
            -- p_From is NULL
                halo_db_util.exec_no_err_commit(k_module_name,
                                                k_package_name,
                                                'SET_ENTITY_ID',
                                                'UPDATE '
                                                || c_tbl.table_name
                                                || ' TGT SET TGT.ENTITY_ID = '
                                                || to_char(nvl(p_to, k_default_entity_id))
                                                || ' WHERE NVL(TGT.ENTITY_ID, -999999999) <> NVL('
                                                || to_char(nvl(p_to, k_default_entity_id))
                                                || ', -999999999);');
            end if;

            halo_db_util.enable_tbl_triggers(c_tbl.table_name);
        end loop;
    end populate_entity_id;

   -- Wrapper
    procedure populate_entity_id (
        p_table_pattern in varchar2,
        p_to            in number
    ) is
    begin
        populate_entity_id(
            p_table_pattern => p_table_pattern,
            p_from          => null,
            p_to            => p_to
        );
    end populate_entity_id;

    procedure populate_tenants is
    begin
      -- Create the root / base config Tenant
      --HALO_DB_UTIL.DISABLE_TBL_TRIGGERS ('GOM_HALO_ENTITIES');
        merge into gom_halo_entities tgt
        using (
            select
                1                    as entity_id,
                'Insife Base Config' as entity_name,
                current_timestamp    as created_date,
                current_timestamp    as last_modified_date
            from
                dual
        ) src on ( src.entity_id = tgt.entity_id )
        when not matched then
        insert (
            tgt.entity_id,
            tgt.entity_name,
            tgt.created_date,
            tgt.last_modified_date )
        values
            ( src.entity_id,
              src.entity_name,
              src.created_date,
              src.last_modified_date );

        commit;
      --HALO_DB_UTIL.ENABLE_TBL_TRIGGERS ('GOM_HALO_ENTITIES');
    end populate_tenants;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'BEGIN'
        );

      -- Recompile/avoid potentially invalid objects
        halo_db_util.recompile_me;
        halo.halo_db_util.recompile_me;
        meddra_load_root.recompile_me;
        halo_mail.recompile_me;
        halo_db_logger.recompile_me;
        halo_db_util.recompile_me;
        log_info(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'END'
        );
    end recompile_me;

    procedure create_new_entity (
        p_entity_name        in varchar2,
        p_entity_id          in number,
        p_ent_root_org_name  in varchar2,
        p_ent_admin_name     in varchar2,
        p_ent_admin_fullname in varchar2,
        p_ent_admin_email    in varchar2 default null,
        p_ent_admin_pw       in varchar2 default null
    ) is

   /*for entity creation*/
        v_entity_name    varchar2(255 char) := p_entity_name; -- e.g. 'Company Z'
        v_entity_id      number := p_entity_id; -- e.g. 999
        v_count          number;

   /*for entity root organization and admin user creation*/
        v_master_id      number;
        v_orgentity_name varchar2(255 char) := p_ent_root_org_name; -- e.g. 'Company Z Root'
        v_orgentity_id   number;
        v_user_id        number;
        v_admin_user_id  number;
        v_user_login_id  varchar2(255 char) := p_ent_admin_name; -- e.g. 'COMPANYZADMIN'
        v_user_fullname  varchar2(255 char) := p_ent_admin_fullname; -- e.g. 'Company Z Admin'

   /*for workspace user*/
        v_email_address  varchar2(255 char) := p_ent_admin_email; --''
        v_web_password   varchar2(255 char) := nvl(p_ent_admin_pw, 'welcome123'); -- e.g. 'welcome123'
    begin

      /*validations*/

      --check entity_id exists
        select
            count(1)
        into v_count
        from
            gom_halo_entities
        where
            entity_id = v_entity_id;

        if v_count > 0 then
            log_error('CREATE_NEW_ENTITY', 'ENTITY_ID already exists!');
            return;
        end if;

      --check entity_name exists
        select
            count(1)
        into v_count
        from
            gom_halo_entities
        where
            entity_name = v_entity_name;

        if v_count > 0 then
            log_error('CREATE_NEW_ENTITY', 'Entity Name already exists!');
            return;
        end if;

      --check user_login_id (admin) exists
        select
            count(1)
        into v_count
        from
            gom_users
        where
            user_login_id = v_user_login_id;

        if v_count > 0 then
            log_error('CREATE_NEW_ENTITY', 'user_login_id for entity admin already exists!');
            return;
        end if;

      /*END validations*/

        select
            user_id
        into v_admin_user_id
        from
            gom_users
        where
            user_login_id = 'ADMIN';

      -- set entity context
        halo.halo_ctx.set_halo_entity_id(v_entity_id);

      /*Create new entity*/

        begin
            insert into gom_halo_entities (
                entity_name,
                entity_id
            ) values ( v_entity_name,
                       v_entity_id );

            commit;
            log_info('CREATE_NEW_ENTITY', 'Entity created. ENTITY_ID: ' || v_entity_id);
        end;

      /*Disable Triggers*/
      -- required because audit log procedures call APEX functions that do not work without APEX session context. session creation not possible in HALODB schema. 
        execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT disable' );
        execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT disable' );

      /*Create Entity Root Organization incl. Entity Admin User*/
        begin

         /*Create Root Orgentity*/

            v_master_id := halo.gom_process_master_seq.nextval;
            halo.gom_create_new_record(
                p_wf_coreprocess => 2, --Entities
                p_orgentity_id   => v_master_id,
                p_title          => v_orgentity_name,
                p_wf_id          => 83, --Entities (Internal)
                p_type           => 304, --Global
                p_new_record     => v_orgentity_id,
                p_master_id      => v_master_id
            );

            log_info('CREATE_NEW_ENTITY', 'Entity Root Organization has been created. MASTER_ID: ' || v_orgentity_id);

         -- add root organization id to entities table
            update gom_halo_entities
            set
                root_orgentity_id = v_orgentity_id
            where
                entity_id = v_entity_id;

         /*Create Admin User in HALO*/
            v_user_id := halo.gom_user_seq.nextval;
            insert into gom_users (
                user_id,
                user_login_id,
                user_fullname,
                email_notification,
                user_orgentity,
                user_locked,
                user_type,
                workflow_notes,
                deleted,
                enforce_tls,
                user_allowassign,
                user_level
            ) values ( v_user_id,
                       v_user_login_id,
                       v_user_fullname,
                       0,
                       v_orgentity_id,
                       0,
                       1,
                       0,
                       0,
                       1,
                       1,
                       1 );

            log_info('CREATE_NEW_ENTITY', 'Entity admin user created. USER_ID: ' || v_user_id);

      
         --Assign admin user to new entity
            insert into gom_user_entities (
                user_id,
                entity_id,
                user_orgentity_id
            ) values ( v_user_id,
                       v_entity_id,
                       v_orgentity_id ); 

         --Assign admin user to root organization
            insert into gom_user_other_organizations (
                user_id,
                orgentity_id
            ) values ( v_user_id,
                       v_orgentity_id ); 

         --Assign base admin usergroups
            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '1',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '23',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '181',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '182',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '744',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( v_user_login_id,
                       '1081',
                       current_timestamp,
                       '0' );

            log_info('CREATE_NEW_ENTITY', 'Base roles assigned to admin user');

         --Assign build-in ADMIN user to new entity
            insert into gom_user_entities (
                user_id,
                entity_id,
                user_orgentity_id
            ) values ( v_admin_user_id,
                       v_entity_id,
                       v_orgentity_id ); 
       
         --Assign build-in ADMIN user to root organization
            insert into gom_user_other_organizations (
                user_id,
                orgentity_id
            ) values ( v_admin_user_id,
                       v_orgentity_id ); 

         --Assign base usergroups to build-in ADMIN
            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '1',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '23',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '181',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '182',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '744',
                       current_timestamp,
                       '0' );

            insert into gom_users_in_groups (
                users_in_groups_user_id,
                users_in_groups_usergroup_id,
                users_in_groups_createtime,
                users_in_groups_readonly
            ) values ( 'ADMIN',
                       '1081',
                       current_timestamp,
                       '0' );

            log_info('CREATE_NEW_ENTITY', 'Base roles assigned to build-in ADMIN user');
            commit;
        exception
            when others then
                log_error('CREATE_NEW_ENTITY',
                          'Error creating root organizazion and admin user. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      /*Enable Triggers*/
        execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT enable' );
        execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT enable' );

      /*Copy entity specific LV items*/
        config_load.do_codelists_single(p_entity_id => v_entity_id);
        config_load.do_system_config_single_tenants(p_entity_id => v_entity_id);

      /*Create entity specific S3 Folders*/
        begin
            halo.gom_create_s3_folder('ENT'
                                      || v_entity_id || '/General');
            halo.gom_create_s3_folder('ENT'
                                      || v_entity_id || '/SFTPIN');
            halo.gom_create_s3_folder('ENT'
                                      || v_entity_id || '/SFTPOUT');
            halo.gom_create_s3_folder('ENT'
                                      || v_entity_id || '/IN');
            commit;
        exception
            when others then
                log_error('CREATE_NEW_ENTITY',
                          'Error creating entity specific S3 Folders. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      /*Update entity specific textract and s3 integration/gateway config switches*/
        begin
            update gom_lv
            set
                lv_charval2 = 'ENT'
                              || v_entity_id
                              || '/General',
                lv_is_factory = 1
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Integration'
                and lv_charval3 = 'S3_PROCESSREC_FOLDER'
                and entity_id = v_entity_id;

            update gom_lv
            set
                lv_charval2 = 'ENT'
                              || v_entity_id
                              || '/SFTPIN',
                lv_is_factory = 1
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Gateway'
                and lv_charval3 = 'INFOLDER'
                and entity_id = v_entity_id;

            update gom_lv
            set
                lv_charval2 = 'ENT'
                              || v_entity_id
                              || '/SFTPOUT',
                lv_is_factory = 1
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Gateway'
                and lv_charval3 = 'OUTFOLDER'
                and entity_id = v_entity_id;

            update gom_lv
            set
                lv_charval2 = 'ENT'
                              || v_entity_id
                              || '/IN',
                lv_is_factory = 1
            where
                    lv_refid = 45
                and lv_charval1 = 'Textract'
                and lv_charval3 = 'INFOLDER'
                and entity_id = v_entity_id;

            update gom_lv
            set
                lv_charval2 = v_orgentity_id,
                lv_is_factory = 1
            where
                    lv_refid = 45
                and lv_charval1 = 'Textract'
                and lv_charval3 = 'Organization ID'
                and entity_id = v_entity_id;

            commit;
        exception
            when others then
                log_error('CREATE_NEW_ENTITY',
                          'Error updating entity specific textract and s3 integration/gateway config switches. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;   

      /*Create admin user in APEX workspace*/
        begin
            apex_util.set_security_group_id(apex_util.find_security_group_id(halo.gom_get_common_profile_value('Core config', 'Workspace'
            )));

            apex_util.create_user(
                p_email_address => v_email_address,
                p_web_password  => v_web_password,
                p_user_name     => v_user_login_id
            );

            commit;
            log_info('CREATE_NEW_ENTITY', 'Admin user created in APEX workspace');
        exception
            when others then
                log_error('CREATE_NEW_ENTITY',
                          'Error creating admin user in APEX workspace. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_debug('CREATE_NEW_ENTITY', 'END');
    exception
        when others then
            log_error('CREATE_NEW_ENTITY',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end create_new_entity;

    procedure initialize_entities (
        p_client_entity_name        in varchar2,
        p_client_entity_id          in number,
        p_client_ent_root_org_id    in number,
        p_client_ent_admin_name     in varchar2,
        p_client_ent_admin_fullname in varchar2,
        p_client_ent_admin_email    in varchar2 default null,
        p_client_ent_admin_pw       in varchar2 default null
    ) is

   /*
   This procedure updates, creates and moves required configuration items after an in place upgrade from HALO version 4.x to HALO 5 (prohalo multitenany).
   It covers the following tasks:
   -- create entity 1 and client entity (assigned/agreed client entity id) in GOM_HALO_ENTITIES table
   -- create Insife Base Config organization in entity 1
   -- move existing usergroups to entity 1
   -- move ADMIN user to entity 1
   -- create whodd share organization in entity 1
   -- create entity 1 S3 Folders (for S3 Integration, textract procedure, S3 Gateway)
   -- create entity 2 admin user
   -- revoke Global Admin role from all users in client entity
   */

   /*for customer root organization renaming and customer admin user creation*/
        v_client_entity_name   varchar2(255 char) := p_client_entity_name; -- e.g. 'Company Z'
        v_client_entity_id     number := p_client_entity_id; -- e.g. 999
        v_client_user_id       number;
        v_client_user_login_id varchar2(255 char) := p_client_ent_admin_name; -- e.g. 'COMPANYZADMIN'
        v_client_user_fullname varchar2(255 char) := p_client_ent_admin_fullname; -- e.g. 'Company Z Admin'
        v_client_email_address varchar2(255 char) := p_client_ent_admin_email; --''
        v_client_web_password  varchar2(255 char) := nvl(p_client_ent_admin_pw, 'welcome123'); -- e.g. 'welcome123'
        v_count                number;

   /*for entity 1 root organization and ADMIN user update*/
        v_master_id            number;
        v_user_id              number;
        v_base_entity_name     varchar2(255 char) := 'Insife Base Config';
        v_base_root_org_name   varchar2(255 char) := 'Insife Base Root';
        v_base_root_org_id     number;
        v_whodd_org_name       varchar2(255 char) := 'Insife WHO DD';
        v_whodd_org_id         number;
    begin

      /*validations*/

      --check Entity 1 exists
        select
            count(1)
        into v_count
        from
            gom_halo_entities
        where
            entity_id = 1;

        if v_count > 0 then
            log_error('INITIALIZE_ENTITIES', 'ENTITY_ID 1 already exists!');
            return;
        end if;

      --check entity_id exists
        select
            count(1)
        into v_count
        from
            gom_halo_entities
        where
            entity_id = v_client_entity_id;

        if v_count > 0 then
            log_error('INITIALIZE_ENTITIES', 'Client ENTITY_ID already exists!');
            return;
        end if;

      --check entity_name exists
        select
            count(1)
        into v_count
        from
            gom_halo_entities
        where
            entity_name = v_client_entity_name;

        if v_count > 0 then
            log_error('INITIALIZE_ENTITIES', 'Client Entity Name already exists!');
            return;
        end if;

      --check user_login_id (admin) exists
        select
            count(1)
        into v_count
        from
            gom_users
        where
            user_login_id = v_client_user_login_id;

        if v_count > 0 then
            log_error('INITIALIZE_ENTITIES', 'user_login_id for client entity admin already exists!');
            return;
        end if;

      --check client root orgentity id exists
        select
            count(1)
        into v_count
        from
            gom_orgentities
        where
            orgentities_id = p_client_ent_root_org_id;

        if v_count = 0 then
            log_error('INITIALIZE_ENTITIES', 'client root orgentity id does not exists!');
            return;
        end if;

      /*END validations*/

      -- set entity context to 1
        halo.halo_ctx.set_halo_entity_id(1);

      /*Create base config entity (1)*/

        begin
            insert into gom_halo_entities (
                entity_name,
                entity_id
            ) values ( v_base_entity_name,
                       1 );

            commit;
            log_info('INITIALIZE_ENTITIES', 'Base Config Entity created. ENTITY_ID: ' || 1);
        end;

      /*Create Base Root Organization and update Admin user*/
        begin

         /*Create Base Root Orgentity*/
            v_master_id := halo.gom_process_master_seq.nextval;
            halo.gom_create_new_record(
                p_wf_coreprocess => 2, --Entities
                p_orgentity_id   => v_master_id,
                p_title          => v_base_root_org_name,
                p_wf_id          => 83, --Entities (Internal)
                p_type           => 304, --Global
                p_new_record     => v_base_root_org_id,
                p_master_id      => v_master_id
            );

            log_info('INITIALIZE_ENTITIES', 'Base Root Organization has been created. MASTER_ID: ' || v_base_root_org_id);

         -- add root organization id to entities table
            update gom_halo_entities
            set
                root_orgentity_id = v_base_root_org_id
            where
                entity_id = 1;

         /*Disable Triggers*/
         -- required because audit log procedures call APEX functions that do not work without APEX session context. session creation not possible in HALODB schema. 
            execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT disable' );
            execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT disable' );

         --move ADMIN to entity 1 and assign new root organization
            update gom_users
            set
                entity_id = 1,
                user_orgentity = v_base_root_org_id
            where
                user_login_id = 'ADMIN';

            commit;
            update gom_users_in_groups
            set
                entity_id = 1
            where
                users_in_groups_user_id = 'ADMIN';
         
         --assign ADMIN to new base root organization
            select
                user_id
            into v_user_id
            from
                gom_users
            where
                user_login_id = 'ADMIN';

            select
                count(1)
            into v_count
            from
                gom_user_other_organizations
            where
                    user_id = v_user_id
                and orgentity_id = p_client_ent_root_org_id;

            if v_count > 0 then
                update gom_user_other_organizations
                set
                    entity_id = 1,
                    orgentity_id = v_base_root_org_id
                where
                        user_id = v_user_id
                    and orgentity_id = p_client_ent_root_org_id;

            else
                insert into gom_user_other_organizations (
                    user_id,
                    orgentity_id
                ) values ( v_user_id,
                           v_base_root_org_id );

            end if;
                  
         --insert ADMIN - entity 1 to gom_user_entities table
            insert into gom_user_entities (
                user_id,
                entity_id,
                user_orgentity_id
            ) values ( v_user_id,
                       1,
                       v_base_root_org_id );

            commit;

         /*Enable Triggers*/
            execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT enable' );
            execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT enable' );
        exception
            when others then
                log_error('INITIALIZE_ENTITIES',
                          'Error creating Base Root Organization and update Admin user. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;
               
         
      /*move all usergroups to entity 1*/
        update gom_usergroups
        set
            entity_id = 1;

        commit;
      
      /*Create WHODD Organization*/
        begin

         /*Create WHODD Orgentity*/
            v_master_id := halo.gom_process_master_seq.nextval;
            halo.gom_create_new_record(
                p_wf_coreprocess => 2, --Entities
                p_orgentity_id   => v_base_root_org_id,
                p_title          => v_whodd_org_name,
                p_wf_id          => 83, --Entities (Internal)
                p_type           => 304, --Global
                p_new_record     => v_whodd_org_id,
                p_master_id      => v_master_id
            );

            log_info('INITIALIZE_ENTITIES', 'WHODD Organization has been created. MASTER_ID: ' || v_whodd_org_id);

         -- add or update whodd org system config switch
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'Dictionaries'
                and lv_charval3 = 'WHODDORG'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = to_char(v_whodd_org_id)
                where
                        lv_refid = 45
                    and lv_charval1 = 'Dictionaries'
                    and lv_charval3 = 'WHODDORG'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           45,
                           'Dictionaries',
                           'WHODDORG',
                           to_char(v_whodd_org_id) );

            end if;

            commit;
         
         -- assign WHODD Orgentity to Base Root Orgentity
            insert into gom_orgentity_x_orgentity (
                oxo_orgentity_id,
                oxo_orgentity_linked_id,
                oxo_orgentity_revision,
                entity_id
            ) values ( v_base_root_org_id,
                       v_whodd_org_id,
                       1,
                       1 );

            commit;
        exception
            when others then
                log_error('INITIALIZE_ENTITIES',
                          'Error creating WHODD Organization. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      /*Create entity 1 S3 Folders*/
        begin
            halo.gom_create_s3_folder('ENT1/General');
            halo.gom_create_s3_folder('ENT1/SFTPIN');
            halo.gom_create_s3_folder('ENT1/SFTPOUT');
            halo.gom_create_s3_folder('ENT1/IN');
            commit;
        exception
            when others then
                log_error('INITIALIZE_ENTITIES',
                          'Error creating entity 1 S3 Folders. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

      /*Create/Update entity 1 textract and s3 integration/gateway config switches*/
        begin
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Integration'
                and lv_charval3 = 'S3_PROCESSREC_FOLDER'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = 'ENT1/General'
                where
                        lv_refid = 45
                    and lv_charval1 = 'S3 Integration'
                    and lv_charval3 = 'S3_PROCESSREC_FOLDER'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    entity_specific,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           1,
                           45,
                           'S3 Integration',
                           'S3_PROCESSREC_FOLDER',
                           'ENT1/General' );

            end if;

            commit;
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Gateway'
                and lv_charval3 = 'INFOLDER'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = 'ENT1/SFTPIN'
                where
                        lv_refid = 45
                    and lv_charval1 = 'S3 Gateway'
                    and lv_charval3 = 'INFOLDER'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    entity_specific,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           1,
                           45,
                           'S3 Gateway',
                           'INFOLDER',
                           'ENT1/SFTPIN' );

            end if;

            commit;
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'S3 Gateway'
                and lv_charval3 = 'OUTFOLDER'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = 'ENT1/SFTPOUT'
                where
                        lv_refid = 45
                    and lv_charval1 = 'S3 Gateway'
                    and lv_charval3 = 'OUTFOLDER'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    entity_specific,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           1,
                           45,
                           'S3 Gateway',
                           'OUTFOLDER',
                           'ENT1/SFTPOUT' );

            end if;

            commit;
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'Textract'
                and lv_charval3 = 'INFOLDER'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = 'ENT1/IN'
                where
                        lv_refid = 45
                    and lv_charval1 = 'Textract'
                    and lv_charval3 = 'INFOLDER'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    entity_specific,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           1,
                           45,
                           'Textract',
                           'INFOLDER',
                           'ENT1/IN' );

            end if;

            commit;
            select
                count(1)
            into v_count
            from
                gom_lv
            where
                    lv_refid = 45
                and lv_charval1 = 'Textract'
                and lv_charval3 = 'Organization ID'
                and entity_id = 1;

            if v_count > 0 then
                update gom_lv
                set
                    lv_charval2 = v_base_root_org_id
                where
                        lv_refid = 45
                    and lv_charval1 = 'Textract'
                    and lv_charval3 = 'Organization ID'
                    and entity_id = 1;

            else
                insert into gom_lv (
                    entity_id,
                    lv_is_factory,
                    entity_specific,
                    lv_refid,
                    lv_charval1,
                    lv_charval3,
                    lv_charval2
                ) values ( 1,
                           1,
                           1,
                           45,
                           'Textract',
                           'Organization ID',
                           v_base_root_org_id );

            end if;

            commit;
        exception
            when others then
                log_error('INITIALIZE_ENTITIES',
                          'Error inserting/updating entity 1 textract and s3 integration/gateway config switches. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end; 

      /***********CLIENT ENTITY SETUP************/
         
      -- set entity context to client entity_id
        halo.halo_ctx.set_halo_entity_id(v_client_entity_id);

      /*Create client entity*/

        begin
            insert into gom_halo_entities (
                entity_name,
                entity_id,
                root_orgentity_id
            ) values ( v_client_entity_name,
                       v_client_entity_id,
                       p_client_ent_root_org_id );

            commit;
            log_info('INITIALIZE_ENTITIES', 'Base Config Entity created. ENTITY_ID: ' || v_client_entity_id);
        end;

      /*Disable Triggers*/
      -- required because audit log procedures call APEX functions that do not work without APEX session context. session creation not possible in HALODB schema. 
        execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT disable' );
        execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT disable' );

      /*Create Admin User in HALO*/
        v_client_user_id := halo.gom_user_seq.nextval;
        insert into gom_users (
            user_id,
            user_login_id,
            user_fullname,
            email_notification,
            user_orgentity,
            user_locked,
            user_type,
            workflow_notes,
            deleted,
            enforce_tls,
            user_allowassign,
            user_level
        ) values ( v_client_user_id,
                   v_client_user_login_id,
                   v_client_user_fullname,
                   0,
                   p_client_ent_root_org_id,
                   0,
                   1,
                   0,
                   0,
                   1,
                   1,
                   1 );

        log_info('INITIALIZE_ENTITIES', 'Client entity admin user created. USER_ID: ' || v_client_user_id);

      --Assign client admin user to root organization
        insert into gom_user_other_organizations (
            user_id,
            orgentity_id
        ) values ( v_client_user_id,
                   p_client_ent_root_org_id ); 

      --Assign base admin usergroups
        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '1',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '23',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '181',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '182',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '744',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( v_client_user_login_id,
                   '1081',
                   current_timestamp,
                   '0' );

      --insert Entity admin - client entity to gom_user_entities table
        insert into gom_user_entities (
            user_id,
            entity_id,
            user_orgentity_id
        ) values ( v_client_user_id,
                   v_client_entity_id,
                   p_client_ent_root_org_id );

        log_info('INITIALIZE_ENTITIES', 'Base roles assigned to client admin user');

      --Assign ADMIN user to root organization
        insert into gom_user_other_organizations (
            user_id,
            orgentity_id
        ) values ( v_user_id,
                   p_client_ent_root_org_id ); 

      --Assign base admin usergroups to ADMIN
        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '1',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '23',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '181',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '182',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '744',
                   current_timestamp,
                   '0' );

        insert into gom_users_in_groups (
            users_in_groups_user_id,
            users_in_groups_usergroup_id,
            users_in_groups_createtime,
            users_in_groups_readonly
        ) values ( 'ADMIN',
                   '1081',
                   current_timestamp,
                   '0' );
      
      --insert ADMIN - client entity to gom_user_entities table
        insert into gom_user_entities (
            user_id,
            entity_id,
            user_orgentity_id
        ) values ( v_user_id,
                   v_client_entity_id,
                   p_client_ent_root_org_id );

        commit;

      --Revoke Global Admin role from non-Entity users
        delete from gom_users_in_groups
        where
                users_in_groups_usergroup_id = 261
            and entity_id <> 1;
      
      --insert all client entity users into GOM_USER_ENTITIES
        insert into gom_user_entities (
            user_id,
            entity_id,
            user_orgentity_id
        )
            (
                select
                    gu.user_id,
                    gu.entity_id,
                    gu.user_orgentity
                from
                    gom_users gu
                where
                        user_type = 1
                    and deleted = 0
                    and entity_id = v_client_entity_id
                    and user_id <> v_user_id
            );

        commit;

      /*Enable Triggers*/
        execute immediate ( 'alter trigger TRG_GOM_USERS_AUDIT enable' );
        execute immediate ( 'alter trigger TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT enable' );

      /*Create admin user in APEX workspace*/
        begin
            apex_util.set_security_group_id(apex_util.find_security_group_id(halo.gom_get_common_profile_value('Core config', 'Workspace'
            )));

            apex_util.create_user(
                p_email_address => v_client_email_address,
                p_web_password  => v_client_web_password,
                p_user_name     => v_client_user_login_id
            );

            commit;
            log_info('INITIALIZE_ENTITIES', 'Admin user created in APEX workspace');
        exception
            when others then
                log_error('INITIALIZE_ENTITIES',
                          'Error creating admin user in APEX workspace. Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        log_debug('INITIALIZE_ENTITIES', 'END');
    exception
        when others then
            log_error('INITIALIZE_ENTITIES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end initialize_entities;

   -- This is for the Data Mart authentication
   -- Do not use over insecure transport (exposes API Key)
    function authenticate_internal (
        p_tenant_id in number,
        p_api_key   in varchar2
    ) return boolean is
        v_tenant_id number := nvl(p_tenant_id, k_default_entity_id);
        v_check     number := 0;
    begin
        log_debug('AUTHENTICATE_INTERNAL', 'BEGIN Authentication request received for: p_Tenant_ID='
                                           || p_tenant_id
                                           || ', p_API_Key='
                                           || p_api_key);

      -- Authentication Disabled Globally?
        if k_authentication_disabled then
            log_warn('AUTHENTICATE_INTERNAL', 'Authentication is disabled globally.  No Authentication required.  Authentication SUCCESS.'
            );
            return true;
        end if;

      -- Check if Tenant exists, has Authentication enabled, is not nullified, and that API Key matches
        begin
            select
                count(1)
            into v_check
            from
                gom_halo_entities t
            where
                    t.entity_id = v_tenant_id
                and t.api_key is not null   -- Comment this line to disable enforcement of security 
                and coalesce(t.api_key, p_api_key, 'ZZZ') = coalesce(p_api_key, 'ZZZ')
                and t.nullified_date is null;

        exception
            when others then
                null;
        end;

      -- Valid?
        if v_check = 1 then
            log_info('AUTHENTICATE_INTERNAL', 'Authentication SUCCESS.');
            return true;
        end if;

      -- Fallback fail
        log_warn('AUTHENTICATE_INTERNAL', 'Authentication FAILURE.');
        return false;
        log_debug('AUTHENTICATE_INTERNAL', 'END');
    exception
        when others then
            log_error('AUTHENTICATE_INTERNAL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return false;
    end authenticate_internal;

    function api_authenticate (
        p_tenant_id      in number,
        p_auth_hash      in varchar2,
        p_auth_timestamp in timestamp
    ) return boolean is

        k_tenant_invalid     constant varchar2(2000 char) := 'NO TENANT';
        v_tenant_id          number := nvl(p_tenant_id, k_default_entity_id);
        v_auth_hash          varchar2(2000 char) := trim(p_auth_hash);
        v_auth_ts            timestamp;
        v_auth_ts_str        varchar2(2000 char);
        v_tenant_api_key     varchar2(2000 char);
        v_auth_hash_expected varchar2(2000 char);
        v_ts_diff            number;
    begin
        log_debug('API_AUTHENTICATE',
                  'BEGIN Authentication request received for: p_Tenant_ID='
                  || p_tenant_id
                  || ', p_Auth_Hash='
                  || p_auth_hash
                  || ', p_Auth_Timestamp='
                  || to_char(p_auth_timestamp, 'RRRR-MM-DD HH24:MI:SS'));

      -- Strip the timezone from the incoming timestamp
        v_auth_ts := halo_db_util.to_timestamp_no_tz(p_ts => p_auth_timestamp);

      -- Authentication Disabled Globally?
        if k_authentication_disabled then
            log_warn('API_AUTHENTICATE', 'Authentication is disabled globally.  No Authentication required.  Authentication SUCCESS.'
            );
            return true;
        end if;

      -- Check if Tenant exists, has Authentication enabled, and is not nullified
        begin
            select
                trim(t.api_key)
            into v_tenant_api_key
            from
                gom_halo_entities t
            where
                    t.entity_id = v_tenant_id
                and t.api_key is not null   -- Comment this line to disable enforcement of security 
                and t.nullified_date is null;

        exception
            when others then
                v_tenant_api_key := k_tenant_invalid;
        end;

      -- Authentication Disabled for Tenant?
        if v_tenant_api_key is null then
         -- Tenant exists, but there is no API Key - return Authentication Success
         -- (The Timestamp cannot be secured without the API Key, so no point in checking it)
            log_info('API_AUTHENTICATE', 'Tenant does not have an API Key.  No Authentication required.  Authentication SUCCESS.');
            return true;
        end if;

      -- Check if Tenant is valid
        if ( v_tenant_api_key = k_tenant_invalid ) then
            log_warn('API_AUTHENTICATE', 'Tenant ID is invalid or disabled.  Authentication FAILURE.');
            return false;
        end if;

      -- Check if Tenant, Hash or Timestamp missing
        if ( p_tenant_id is null )
        or ( v_auth_hash is null )
        or ( p_auth_timestamp is null ) then
            log_warn('API_AUTHENTICATE', 'Tenant ID, Auth Hash or Auth Timestamp is missing.  Authentication FAILURE.');
            return false;
        end if;

      -- Check if timestamp expired
        v_ts_diff := halo_db_util.timestamp_diff(current_date, v_auth_ts);   -- Use CURRENT_DATE to drop timezone, and compare with incoming timestamp without timezone.
        if ( v_ts_diff > k_authentication_expiry ) then  -- 2 hours
            log_warn('API_AUTHENTICATE',
                     'Auth Timestamp has expired (age is '
                     || to_char(v_ts_diff)
                     || ' seconds).  Authentication FAILURE.');
            return false;
        end if;

        if ( v_ts_diff < 0 ) then  -- 2 hours
            log_warn('API_AUTHENTICATE',
                     'Auth Timestamp is in the future (age is '
                     || to_char(v_ts_diff)
                     || ' seconds).  Current DB time is: '
                     || to_char(current_date, 'rrrr-mm-dd hh24:mi:ss')
                     || '.  Authentication FAILURE.');

            return false;
        end if;

      -- Validate hash - Does our hash match the callers hash?
        v_auth_ts_str := trim(replace(
            to_char(v_auth_ts, 'RRRR-MM-DD HH24:MI:SS'),
            ' ',
            'T'
        ));

        v_auth_hash_expected := halo_db_util.hash_sha256('TEN'
                                                         || to_char(v_tenant_id)
                                                         || ';'
                                                         || v_auth_ts_str
                                                         || ';' || v_tenant_api_key);

        if v_auth_hash = v_auth_hash_expected then
            log_info('API_AUTHENTICATE', 'Auth hash is valid.  Authentication SUCCESS.');
            return true;
        else
            log_warn('API_AUTHENTICATE', 'Auth hash is invalid.  Expected hash '
                                         || v_auth_hash_expected
                                         || ' but received hash '
                                         || v_auth_hash
                                         || '.  Authentication FAILURE.');

            return false;
        end if;

        log_info('API_AUTHENTICATE',
                 'END Authentication result for: v_Tenant_ID='
                 || v_tenant_id
                 || ', v_Auth_Hash='
                 || v_auth_hash
                 || ', v_Auth_TS='
                 || to_char(v_auth_ts, 'RRRR-MM-DD HH24:MI:SS'));

      -- Fallback fail
        log_warn('API_AUTHENTICATE', 'Authentication FAILURE.');
        return false;
        log_debug('API_AUTHENTICATE', 'END');
    exception
        when others then
            log_error('API_AUTHENTICATE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return false;
    end api_authenticate;

   -- Wrapper for p_Auth_Timestamp_Str
    function api_authenticate (
        p_tenant_id          in number,
        p_auth_hash          in varchar2,
        p_auth_timestamp_str in varchar2
    ) return boolean is
        v_auth_ts_tmp varchar2(2000 char) := upper(trim(p_auth_timestamp_str));
        v_auth_ts     timestamp;
    begin
        log_debug('API_AUTHENTICATE',
                  'BEGIN Wrapper, p_Tenant_ID='
                  || to_char(p_tenant_id)
                  || ', p_Auth_Hash='
                  || p_auth_hash
                  || ', p_Auth_Timestamp_Str='
                  || p_auth_timestamp_str);

      -- Parse date/timestamp
        if v_auth_ts_tmp is not null then
            begin
                v_auth_ts := halo_db_util.get_timestamp(v_auth_ts_tmp);
                log_debug('API_AUTHENTICATE',
                          'Interpreted Auth Timestamp as: v_auth_ts=' || to_char(v_auth_ts, 'RRRR-MM-DD HH24:MI:SS'));
            exception
                when others then
                    log_warn('API_AUTHENTICATE',
                             'Authentication block present, but unable to parse Auth Timestamp: '
                             || v_auth_ts_tmp
                             || '.  Check the AUTH_TIMESTAMP field value has the current date/time in international format.  Exception: '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace());
               --RAISE_APPLICATION_ERROR (k_EX_NOT_AUTHENTICATED, 'API requires authentication, but the sender could not be authenticated.  Check the AUTH_TIMESTAMP field value has the current date/time in international format.');
                    return false;
            end;

        else
         -- If Timestamp not provided, default it to the time right now
         -- (doesnt make sense for hash verification, but needed if Authentication is disabled!)
            v_auth_ts := current_timestamp;
        end if;

        return api_authenticate(
            p_tenant_id      => p_tenant_id,
            p_auth_hash      => p_auth_hash,
            p_auth_timestamp => v_auth_ts
        );

        log_debug('API_AUTHENTICATE', 'END');
    exception
        when others then
            log_error('API_AUTHENTICATE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return false;
    end api_authenticate;

    function get_root_org (
        p_tenant_id in number
    ) return number is
        v_root_org_id number;
    begin
      -- k_ROOT_ENTITY_ID      CONSTANT NUMBER := 1;
      -- k_DEFAULT_ENTITY_ID   CONSTANT NUMBER := 1;
      -- k_DEFAULT_OWNER_ID    CONSTANT NUMBER := 1;

      -- Get the earliest non-nullified Root Org ID for the specified Tenant
      -- Of course there is supposed to only be 1 record per Tenant, but just in case
        select
            nvl(
                min(root_orgentity_id),
                k_default_owner_id
            )
        into v_root_org_id
        from
            gom_halo_entities
        where
                entity_id = p_tenant_id
            and nullified_date is null;

        return v_root_org_id;
    end get_root_org;

end prohalo_root;
/

