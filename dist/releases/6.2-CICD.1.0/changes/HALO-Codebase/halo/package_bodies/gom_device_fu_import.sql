-- liquibase formatted sql
-- changeset HALO:1764324685249 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_device_fu_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_device_fu_import.sql:null:5092614d99d495d3a26ffaeecbed795fba275689:create

create or replace package body halo.gom_device_fu_import as
/******************************************************************************
   NAME:       GOM_DEVICE_FU_IMPORT
   PURPOSE:    Dynamically generates SQL to populate the follow-up tables for DEVICE case follow-up import handling 
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
   2.0        2022-10-17    Peter Stroyer Pallesen  Updated to handle changed revisioning (when the SQL runs, the new revision is not yet created) https://insife.atlassian.net/browse/HLP-2454
   3.0        2022-10-30    psp                     adding missing MIR tables https://insife.atlassian.net/browse/HLP-2454  
   4.0        2023-12-08    PSP                     HLP-7391: Added ENTITY_ID to all procs (this is needed due to the dynamic insert into .. select construction)  
   5.0        2024-02-14    PSP                     HLP-8014: Added new unique element name attribute support  
   6.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
   7.0        2024-12-04    Lada Skoflic            In all procedure calls added new arguments p_init_revision and p_fu_revision with default value null (CUST-1134)

 
******************************************************************************/
/*
Example SQL to auto-populate the dataelement configuration table - here for the items on page 241:
INSERT INTO GOM_LV (LV_REFID, LV_NUMVAL1, LV_NUMVAL2, LV_CHARVAL1, LV_CHARVAL2, LV_CHARVAL5, LV_CHARVAL6, LV_IS_FACTORY,LV_CHARVAL7) 
SELECT 103, GOM_LV_NUMVAL1_ID.NEXTVAL, 0, ITEM_NAME, REPLACE(LABEL, '''', ''), 'MIR_ADMIN_INFO', ITEM_SOURCE, 0, NVL(LOV_DEFINITION, LOV_NAMED_LOV)
FROM APEX_APPLICATION_PAGE_ITEMS WHERE APPLICATION_ID = 100 AND PAGE_ID = 242 AND LABEL IS NOT NULL AND ITEM_SOURCE IS NOT NULL AND ITEM_SOURCE_TYPE = 'Region Source Column';
INSERT INTO GOM_LV (LV_REFID, LV_NUMVAL1, LV_NUMVAL2, LV_CHARVAL1, LV_CHARVAL2, LV_CHARVAL5, LV_CHARVAL6, LV_IS_FACTORY,LV_CHARVAL7) 
SELECT 103, GOM_LV_NUMVAL1_ID.NEXTVAL, 0, '', 'MIR Device info', 'MIR_ADMIN_INFO', '', 0, 'MIR_ADMIN_INFO.MASTER_ID = GOM_PROCESS_MASTER.MASTER_ID AND MIR_ADMIN_INFO.REVISION = GOM_PROCESS_MASTER.REVISION'
FROM dual;
*/

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;

/******************************************************************************
   NAME:       GET_DECODED_COL_SQL
   PURPOSE:    Creates decode SQL statement when needed (if filter is configured in the dataelement codelist)
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
    function get_decoded_col_sql (
        p_filter      varchar2,
        p_column_name varchar2
    ) return varchar2 is
    begin
        if p_filter is not null then
            return '('
                   || replace(p_filter, ':1', p_column_name)
                   || ') ';
        else
            return p_column_name;
        end if;
    end;

    function remove_special_chars (
        p_input varchar2
    ) return varchar2 is
    begin
        return replace(p_input, '''', '''''');
    end;

    procedure get_section_sql (
        p_tablename      varchar2,
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number,
        p_excludecolumns varchar2 default null
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_SQL
   PURPOSE:    Generic section for population of main (master_id, revision) tables
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
    -- Table column placeholders
        l_table_name        varchar2(100) := p_tablename;
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID '
            || ' FROM (Select CASE WHEN I.'
            || d.columnname
            || ' IS NULL AND F.'
            || d.columnname
            || ' IS NOT NULL THEN ''ADDED'' WHEN I.'
            || d.columnname
            || ' IS NOT NULL AND F.'
            || d.columnname
            || ' IS NULL THEN ''REMOVED'' WHEN TO_CHAR(I.'
            || d.columnname
            || ') != TO_CHAR(F.'
            || d.columnname
            || ') THEN ''CHANGED'' ELSE '''' END "UPDATED", '''
            || d.description
            || ''' AS "LABEL", TO_CHAR('
            || get_decoded_col_sql(d.filter, 'I.' || d.columnname)
            || ') AS "EXISTING", TO_CHAR('
            || get_decoded_col_sql(d.filter, 'F.' || d.columnname)
            || ') AS "FOLLOW_UP", '''
            || d.columnname   dataelement1, 
        --''' AS "COLUMNNAME", ''UPDATE ' || l_table_name || ' SET ' || D.COLUMNNAME || ' = '''''' || GOM_DEVICE_FU_IMPORT.REMOVE_SPECIAL_CHARS(F.' 
        --|| D.COLUMNNAME  || ') || '''''' WHERE MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
        --''' AS "COLUMNNAME", ''UPDATE ' || l_table_name || ' SET ' || D.COLUMNNAME || ' = '''''' || ''q''''{'' || F.' || D.COLUMNNAME  || ' || ''}''''' || ' WHERE MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ''' AS "COLUMNNAME", ''UPDATE '
            || l_table_name
            || ' SET '
            || d.columnname
            || ' = '' || ''q''''{'' || F.'
            || d.columnname
            || ' || ''}'''''
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''' AS "SQL_STMT" FROM '
            || l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ') UNION ALL ' dataelement2
        from
            view_dataelements d
            left join (
                select
                    regexp_substr(p_excludecolumns, '[^:]+', 1, level) col
                from
                    dual
                connect by
                    regexp_substr(p_excludecolumns, '[^:]+', 1, level) is not null
            )                 excl on excl.col = d.columnname
        where
                d.hide = 0
            and d.tablename = l_table_name
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
            and excl.col is null -- Exclusion columns
        order by
            d.columnname asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                log_debug('GET_SECTION_SQL', 'DEBUG: GET_SECTION_SQL, dataelement1: ' || rec.dataelement1);
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                log_debug('GET_SECTION_SQL', 'DEBUG: GET_SECTION_SQL, dataelement2: ' || rec.dataelement2);
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

            end loop;

        end if;

        l_sql := rtrim(l_sql, 'UNION ALL ');
        if l_sql is not null then
            open l_subcur for l_sql;

            loop
                fetch l_subcur into l_record;
                exit when l_subcur%notfound;
                log_debug('GET_SECTION_SQL', 'DEBUG: GET_SECTION_SQL, insert into GOM_FU_INTAKE_STAGING: '
                                             || p_collection_id
                                             || l_table_name
                                             || l_record.label
                                             || l_record.columnname
                                             || l_record.sql_stmt
                                             || l_record."UPDATE"
                                             || l_record.existing
                                             || l_record.follow_up);

                insert into gom_fu_intake_staging (
                    accepted,
                    collection_id,
                    table_name,
                    pk,
                    label,
                    columnname,
                    sql_stmt,
                    "UPDATE",
                    existing,
                    follow_up
                ) values ( null,
                           p_collection_id,
                           l_table_name,
                           gom_fu_intake_staging_seq.nextval,
                           l_record.label,
                           l_record.columnname,
                           l_record.sql_stmt,
                           l_record."UPDATE",
                           l_record.existing,
                           l_record.follow_up );

                log_debug('GET_SECTION_SQL', 'DEBUG: GET_SECTION_SQL, insert into GOM_FU_INTAKE_STAGING passed for this instance');
                exit when l_subcur%notfound;
            end loop;

            close l_subcur;
        end if;

    end;

    procedure get_section_sql_clobs (
        p_tablename      varchar2,
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number,
        p_includecolumn  varchar2 default null
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_SQL_CLOBS
   PURPOSE:    Generic section for population of main (master_id, revision) tables (used to handle CLOB fields)
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
    -- Table column placeholders
        l_table_name        varchar2(100) := p_tablename;
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT  null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN dbms_lob.compare(EXISTING, FOLLOW_UP) = 0 THEN null else SQL_STMT END SQL_STMT, UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED , '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN I.'
            || d.columnname
            || ' IS NULL AND F.'
            || d.columnname
            || ' IS NOT NULL THEN ''ADDED'' WHEN I.'
            || d.columnname
            || ' IS NOT NULL AND F.'
            || d.columnname
            || ' IS NULL THEN ''REMOVED'''
            || ' WHEN dbms_lob.compare(F.'
            || d.columnname
            || ', I.'
            || d.columnname
            || ') <> 0 THEN ''CHANGED'' ELSE '''' END "UPDATED", '''
            || d.description
            || ''' AS "LABEL", I.'
            || d.columnname
            || ' AS "EXISTING", F.'
            || d.columnname
            || ' AS "FOLLOW_UP", '''
            || d.columnname
            || ''' AS "COLUMNNAME", ''UPDATE '
            || l_table_name
            || ' SET '
            || d.columnname
            || ' = (SELECT '
            || d.columnname
            || ' FROM '
            || l_table_name
            || ' WHERE MASTER_ID = '
            || p_fu_master_id
            || ' AND REVISION = '
            || l_fu_revision
            || ') WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''' AS "SQL_STMT" FROM '
            || l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ') UNION ALL ' dataelement
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = l_table_name
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
            and columnname = p_includecolumn
        order by
            d.columnname asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement),
                                     rec.dataelement);
            end loop;

        end if;

        l_sql := rtrim(l_sql, 'UNION ALL ');
        if l_sql is not null then
            open l_subcur for l_sql;

            loop
                fetch l_subcur into l_record;
                exit when l_subcur%notfound;
                insert into gom_fu_intake_staging (
                    accepted,
                    collection_id,
                    table_name,
                    pk,
                    label,
                    columnname,
                    sql_stmt,
                    "UPDATE",
                    existing,
                    follow_up
                ) values ( null,
                           p_collection_id,
                           l_table_name,
                           gom_fu_intake_staging_seq.nextval,
                           l_record.label,
                           l_record.columnname,
                           l_record.sql_stmt,
                           l_record."UPDATE",
                           l_record.existing,
                           l_record.follow_up );

                exit when l_subcur%notfound;
            end loop;

            close l_subcur;
        end if;

    end;

    procedure get_section_mir_admin_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_ADMIN_INFO_SQL
   PURPOSE:    Populates follow-up data for the MIR_ADMIN_INFO-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_admin_info
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_admin_info (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_ADMIN_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_mir_device_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEVICE_INFO_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEVICE_INFO-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_device_info
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_device_info (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_DEVICE_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_mir_device_class_mdr_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEVICE_CLASS_MDR_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEVICE_CLASS_MDR-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_device_class_mdr
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_device_class_mdr (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_DEVICE_CLASS_MDR', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_mir_device_class_ivdr_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEVICE_CLASS_IVDR_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEVICE_CLASS_IVDR-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/

        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_device_class_ivdr
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_device_class_ivdr (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_DEVICE_CLASS_IVDR', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_generic_repeatable_table_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number,
        p_table_name     in varchar2,
        p_parent_table   in varchar2,
        p_parent_pk      in varchar2,
        p_pk             in varchar2,
        p_pk_seq         in varchar2,
        p_uniquerowcol   in varchar2
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL	_SQL
   PURPOSE:    Generates the sql for generic, repeatable tables
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_pos               number;
        l_subpart           clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
 
    -- Table column placeholders
        l_table_name        varchar2(100) := p_table_name;
        l_parent_table      varchar2(100) := p_parent_table;
        l_parent_pk         varchar2(100) := p_parent_pk;
        l_pk                varchar2(100) := p_pk;
        l_pk_seq            varchar2(100) := p_pk_seq;
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS '
            || 'WHERE HIDE = 0 AND TABLENAME = '''
            || l_table_name
            || ''' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, '
            || 'CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, '
            || 'EXISTING, FOLLOW_UP, NULL ACCEPTED , '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN ''UPDATED'' WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN ''ADDED'' '
            || 'WHEN I.'
            || l_pk
            || ' IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME",'
 
                    -- Update
            || ' CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN '
                    --|| ' TO_CHAR(''UPDATE ' || l_table_name || ' SET ' || LISTAGG(D.COLUMNNAME || ' = '''''' || GOM_DEVICE_FU_IMPORT.REMOVE_SPECIAL_CHARS(F.' 
                    --|| D.COLUMNNAME || ')', ' || '''''', ')  || ' || '''''' WHERE ' || LISTAGG(D.COLUMNNAME || ' = '''''' || I.' 
                    --|| D.COLUMNNAME, ' || '''''' AND ')  || ' || '''''' AND ' 
            || ' TO_CHAR(''UPDATE '
            || l_table_name
            || ' SET '
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE '
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || I.'
                    || d.columnname, ' || ''}'''''' || '' AND ')
            || ' || ''}'''''
            || ' AND '
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ') '''
 
                    -- Delete
            || ')  WHEN F.'
            || l_pk
            || ' IS NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN '
                    --|| ' TO_CHAR(''DELETE FROM ' || l_table_name || ' WHERE ' || LISTAGG(D.COLUMNNAME || ' = '''''' || GOM_DEVICE_FU_IMPORT.REMOVE_SPECIAL_CHARS(I.' 
                    --|| D.COLUMNNAME|| ')', ' || '''''' AND ')  || ' || '''''' AND ' 
            || ' TO_CHAR(''DELETE FROM '
            || l_table_name
            || ' WHERE '
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || I.'
                    || d.columnname, ' || ''}'''''' || '' AND ')
            || ' || ''}'''''
            || ' AND '
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ') '''
                    -- Insert
            || ') WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN TO_CHAR(''INSERT INTO '
            || l_table_name
            || ' ('
            || l_pk
            || ', '
            || l_parent_pk
            || ', '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || l_pk_seq
            || ', '
            || '(SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_new_revision
            || ')'
            || ', ' 
                    --|| LISTAGG(''''''' || GOM_DEVICE_FU_IMPORT.REMOVE_SPECIAL_CHARS(F.' || D.COLUMNNAME || ')', ' || '''''', ') || ' || '''''')' dataElement2,
                    --|| LISTAGG(' || ''q''''{'' || F.' || D.COLUMNNAME, ' || ''}'''''' || '', ') || ' || ''}''''' || ')' dataElement2,
            ||
            listagg(' q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'            dataelement2,
            ''') END AS "SQL_STMT", F.'
            || l_pk
            || ' FU_ID, I.'
            || l_pk
            || ' INIT_ID FROM '
            || l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON decode(I.'
            || p_uniquerowcol
            || ', F.'
            || p_uniquerowcol
            || ', 1, 0) = 1'
            || ' AND F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ' AND I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' WHERE I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' OR F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ') UNION ALL ' dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = ''
                              || l_table_name
                              || ''
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
        order by
            unique_element_name asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                log_debug('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL', 'DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, dataelement1: ' || rec.dataelement1
                );
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                log_debug('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL', 'DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, dataelement2: ' || rec.dataelement2
                );
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

                log_debug('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL', 'DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, dataelement3: ' || rec.dataelement3
                );
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement3),
                                     rec.dataelement3);

            end loop;

        end if;

        l_sql := rtrim(l_sql, 'UNION ALL ');
        --LOG_DEBUG ('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL','DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, l_sql after rtrim and replace: ' || l_sql);
        if l_sql is not null then
            open l_subcur for l_sql;

            loop
                fetch l_subcur into l_record;
                exit when l_subcur%notfound;
                log_debug('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL', 'DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, insert into GOM_FU_INTAKE_STAGING: '
                                                                      || p_collection_id
                                                                      || l_table_name
                                                                      || l_record.label
                                                                      || l_record.columnname
                                                                      || l_record.sql_stmt
                                                                      || l_record."UPDATE"
                                                                      || l_record.existing
                                                                      || l_record.follow_up);

                insert into gom_fu_intake_staging (
                    accepted,
                    collection_id,
                    table_name,
                    pk,
                    label,
                    columnname,
                    sql_stmt,
                    "UPDATE",
                    existing,
                    follow_up
                ) values ( null,
                           p_collection_id,
                           l_table_name,
                           gom_fu_intake_staging_seq.nextval,
                           l_record.label,
                           l_record.columnname,
                           l_record.sql_stmt,
                           l_record."UPDATE",
                           l_record.existing,
                           l_record.follow_up );

                log_debug('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL', 'DEBUG: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, insert into GOM_FU_INTAKE_STAGING passed for this instance'
                );
            end loop;

            close l_subcur;
        end if;
    --exception when others then LOG_ERROR ('GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL','ERROR: GET_SECTION_GENERIC_REPEATABLE_TABLE_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_mir_dev_distrib_country_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEV_DISTRIB_COUNTRY_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEV_DISTRIB_COUNTRY	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_DEV_DISTRIB_COUNTRY',
            p_parent_table   => 'MIR_DEVICE_INFO',
            p_parent_pk      => 'MIR_DEVICE_INFO_ID',
            p_pk             => 'MIR_DEV_DISTRIB_COUNTRY_ID',
            p_pk_seq         => 'SEQ_MIR_DEV_DISTRIB_COUNTRY_PK.NEXTVAL',
            p_uniquerowcol   => 'COUNTRY_VALUE'
        );
    end;

    procedure get_section_mir_dev_nb_id_num_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEV_NB_ID_NUM_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEV_NB_ID_NUM	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_DEV_NB_ID_NUM',
            p_parent_table   => 'MIR_DEVICE_INFO',
            p_parent_pk      => 'MIR_DEVICE_INFO_ID',
            p_pk             => 'MIR_DEV_NB_ID_NUM_ID',
            p_pk_seq         => 'SEQ_MIR_DEV_NB_ID_NUM_PK.NEXTVAL',
            p_uniquerowcol   => 'NB_ID_NUM_VALUE'
        );
    end;

    procedure get_section_mir_patient_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_PATIENT_INFO_SQL
   PURPOSE:    Populates follow-up data for the MIR_PATIENT_INFO-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_patient_info
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_patient_info (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        begin
            get_section_sql('MIR_PATIENT_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                            p_collection_id, 'PATIENT_PRIOR_MEDICATION_NARRATIVE');
            get_section_sql_clobs('MIR_PATIENT_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                                  p_collection_id, 'PATIENT_PRIOR_MEDICATION_NARRATIVE');
        end;

    end;

    procedure get_section_mir_patient_info_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_PATIENT_INFO_CODE_CHOICE_SQL
   PURPOSE:    Populates follow-up data for the MIR_PATIENT_INFO_CODE_CHOICE	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_CLINICAL_EVENT_INFO_CODE_CHOICE',
            p_parent_table   => 'MIR_CLINICAL_EVENT_INFO',
            p_parent_pk      => 'MIR_CLINICAL_EVENT_INFO_ID',
            p_pk             => 'MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_ID',
            p_pk_seq         => 'SEQ_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_PK.NEXTVAL',
            p_uniquerowcol   => 'IMDRF_CODE_CHOICE_VALUE'
        );
    end;

    procedure get_section_mir_clinical_event_info_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_CLINICAL_EVENT_INFO_CODE_CHOICE_SQL
   PURPOSE:    Populates follow-up data for the MIR_CLINICAL_EVENT_INFO_CODE_CHOICE	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_PATIENT_INFO_CODE_CHOICE',
            p_parent_table   => 'MIR_PATIENT_INFO',
            p_parent_pk      => 'MIR_PATIENT_INFO_ID',
            p_pk             => 'MIR_PATIENT_INFO_CODE_CHOICE_ID',
            p_pk_seq         => 'SEQ_MIR_PATIENT_INFO_CODE_CHOICE_PK.NEXTVAL',
            p_uniquerowcol   => 'MIR_PATIENT_INFO_CHOICE_VALUE'
        );
    end;

    procedure get_section_mir_clinical_event_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_CLINICAL_EVENT_INFO_SQL
    PURPOSE:    Populates follow-up data for the MIR_CLINICAL_EVENT_INFO-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-02-22    Peter Stroyer Pallesen  Created
    ******************************************************************************/
    begin
        get_section_sql('MIR_CLINICAL_EVENT_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, 'EVENT_DESCRIPTION_NARRATIVE:PATIENT_REMEDIAL_ACTION');
        get_section_sql_clobs('MIR_CLINICAL_EVENT_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'EVENT_DESCRIPTION_NARRATIVE');
        get_section_sql_clobs('MIR_CLINICAL_EVENT_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'PATIENT_REMEDIAL_ACTION');
    end;

    procedure get_section_mir_mfr_investigation_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_MFR_INVESTIGATION_SQL
    PURPOSE:    Populates follow-up data for the MIR_MFR_INVESTIGATION-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-02-22    Peter Stroyer Pallesen  Created
    1.1        2022-07-24    PSP, Changed MFR_WHY_NOT_REPORTABLE to be handled as CLOB, https://insife.atlassian.net/browse/HLP-1769 
    ******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_mfr_investigation
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_mfr_investigation (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, 'ROOT_CAUSES:CORRECTIVE_ACTION_NARRATIVE:CORRECTIVE_ACTION_SCHEDULE_NARRATIVE:MFR_FINAL_COMMENTS_NARRATIVE:MFR_INITIAL_CORREC_ACTION_NARRATIVE:FURTHER_INVESTIGATION_NARRATIVE:INTERNAL_OUTCOME_NOTES:IMDRF_MISSING_CODE_CAUSE_INV_NARRATIVE:IMDRF_MISSING_COMP_CODES_NARRATIVE:MFR_WHY_NOT_REPORTABLE'
                        );
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'ROOT_CAUSES');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'CORRECTIVE_ACTION_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'CORRECTIVE_ACTION_SCHEDULE_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'MFR_FINAL_COMMENTS_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'MFR_INITIAL_CORREC_ACTION_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'FURTHER_INVESTIGATION_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'INTERNAL_OUTCOME_NOTES');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'IMDRF_MISSING_CODE_CAUSE_INV_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'IMDRF_MISSING_COMP_CODES_NARRATIVE');
        get_section_sql_clobs('MIR_MFR_INVESTIGATION', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'MFR_WHY_NOT_REPORTABLE');
    end;

    procedure get_section_mir_mfr_inv_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_MFR_INV_CODE_CHOICE_SQL
   PURPOSE:    Populates follow-up data for the MIR_MFR_INV_CODE_CHOICE	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_MFR_INV_CODE_CHOICE',
            p_parent_table   => 'MIR_MFR_INVESTIGATION',
            p_parent_pk      => 'MIR_MFR_INVESTIGATION_ID',
            p_pk             => 'MIR_MFR_INV_CODE_CHOICE_ID',
            p_pk_seq         => 'SEQ_MIR_MFR_INV_CODE_CHOICE_PK.NEXTVAL',
            p_uniquerowcol   => 'MIR_MFR_INV_CODE_CHOICE_VALUE'
        );
    end;

    procedure get_section_mir_similar_incidents_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_SIMILAR_INCIDENTS_SQL
    PURPOSE:    Populates follow-up data for the MIR_SIMILAR_INCIDENTS-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-02-22    Peter Stroyer Pallesen  Created
    ******************************************************************************/
    begin
        get_section_sql('MIR_SIMILAR_INCIDENTS', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, 'NUMBER_BASED_ON_OTHER_NARRATIVE');
        get_section_sql_clobs('MIR_SIMILAR_INCIDENTS', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'NUMBER_BASED_ON_OTHER_NARRATIVE');
    end;

    procedure get_section_mir_incident_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_INCIDENT_SQL
    PURPOSE:    Populates follow-up data for the MIR_INCIDENT-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-11-17    Peter Stroyer Pallesen  Created
    ******************************************************************************/
    begin
        get_section_sql('MIR_INCIDENT', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, 'ADDITIONAL_COMMENTS_NARRATIVE');
        get_section_sql_clobs('MIR_INCIDENT', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                              p_collection_id, 'ADDITIONAL_COMMENTS_NARRATIVE');
    end;

    procedure get_section_mir_initial_reporter_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_INITIAL_REPORTER_INFO_SQL
    PURPOSE:    Populates follow-up data for the MIR_INITIAL_REPORTER_INFO-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-02-22    Peter Stroyer Pallesen  Created
    ******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_initial_reporter_info
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_initial_reporter_info (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_INITIAL_REPORTER_INFO', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_mir_contact_info_reporter_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
    /******************************************************************************
    NAME:       GET_SECTION_MIR_CONTACT_INFO_REPORTER_INFO_SQL
    PURPOSE:    Populates follow-up data for the MIR_CONTACT_INFO_REPORTER-section
    Ver        Date          Author                  Description
    ---------  ----------    -----------             ------------------------------------
    1.0        2022-02-22    Peter Stroyer Pallesen  Created
    ******************************************************************************/
        l_exists number;
    begin
        select
            count(1)
        into l_exists
        from
            mir_contact_info_reporter
        where
                master_id = p_init_master_id
            and revision = nvl(p_init_revision,
                               gom_current_prec_revision(p_init_master_id));

        if l_exists = 0 then
            insert into mir_contact_info_reporter (
                master_id,
                revision
            ) values ( p_init_master_id,
                       nvl(p_init_revision,
                           gom_current_prec_revision(p_init_master_id)) );

        end if;

        get_section_sql('MIR_CONTACT_INFO_REPORTER', p_init_master_id, p_init_revision, p_fu_master_id, p_fu_revision,
                        p_collection_id, null);
    end;

    procedure get_section_mir_reporter_details_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_REPORTER_DETAILS_SQL	_SQL
   PURPOSE:    Generates the sql for MIR_REPORTER_DETAILS (Initial reporter)
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
 
    -- Table column placeholders
        l_table_name        varchar2(100) := 'MIR_REPORTER_DETAILS';
        l_parent_table      varchar2(100) := 'MIR_INITIAL_REPORTER_INFO';
        l_parent_pk         varchar2(100) := 'MIR_REPORTER_DETAILS_ID';
        l_pk                varchar2(100) := 'MIR_REPORTER_DETAILS_ID';
        l_pk_seq            varchar2(100) := 'SEQ_MIR_REPORTER_DETAILS_PK.NEXTVAL';
        l_uniquerowcol      varchar2(100) := 'MIR_REPORTER_DETAILS_TYPE_ID';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS '
            || 'WHERE HIDE = 0 AND TABLENAME = '''
            || l_table_name
            || ''' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, '
            || 'CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, '
            || 'EXISTING, FOLLOW_UP, NULL ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN ''UPDATED'' WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN ''ADDED'' '
            || 'WHEN I.'
            || l_pk
            || ' IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME",'
 
                    -- Update 
            || ' CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN '
            || ' TO_CHAR(''UPDATE '
            || l_table_name
            || ' F SET '
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
                    --|| ' || '''' WHERE MIR_REPORTER_DETAILS_TYPE_ID = '''''' || F.MIR_REPORTER_DETAILS_TYPE_ID || '''''' AND (' 
            || ' WHERE MIR_REPORTER_DETAILS_TYPE_ID = '''''' || F.MIR_REPORTER_DETAILS_TYPE_ID || '''''' AND ('
            || l_pk
            || ' = (SELECT '
            || l_pk
            || ' FROM '
            || l_parent_table
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ')) '''
            || ') END AS "SQL_STMT", F.'
            || l_pk
            || ' FU_ID, I.'
            || l_pk
            || ' INIT_ID FROM ' dataelement2,
            l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON decode(I.'
            || l_uniquerowcol
            || ', F.'
            || l_uniquerowcol
            || ', 1, 0) = 1'
            || ' AND F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ' AND I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' WHERE I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' OR F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ') UNION ALL '   dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = ''
                              || l_table_name
                              || ''
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
        order by
            unique_element_name asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_SQL, dataelement1: ' || rec.dataElement2);
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1); 
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_SQL, dataelement2: ' || rec.dataElement2);
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2); 
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_SQL, dataelement3: ' || rec.dataElement2);
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement3),
                                     rec.dataelement3);

            end loop;

        end if;

        l_sql := rtrim(l_sql, 'UNION ALL ');
        if l_sql is not null then
            open l_subcur for l_sql;

            loop
                fetch l_subcur into l_record;
                exit when l_subcur%notfound;
                insert into gom_fu_intake_staging (
                    accepted,
                    collection_id,
                    table_name,
                    pk,
                    label,
                    columnname,
                    sql_stmt,
                    "UPDATE",
                    existing,
                    follow_up
                ) values ( null,
                           p_collection_id,
                           l_table_name,
                           gom_fu_intake_staging_seq.nextval,
                           l_record.label,
                           l_record.columnname,
                           l_record.sql_stmt,
                           l_record."UPDATE",
                           l_record.existing,
                           l_record.follow_up );

            end loop;

            close l_subcur;
        end if;

    end;

    procedure get_section_mir_reporter_details_contact_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL	_SQL
   PURPOSE:    Generates the sql for MIR_REPORTER_DETAILS (For contact reporter details)
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
 
    -- Table column placeholders
        l_table_name        varchar2(100) := 'MIR_REPORTER_DETAILS';
        l_parent_table      varchar2(100) := 'VIEW_MIR_CONTACT_INFO_REPORTER_NORMALIZED';
        l_parent_pk         varchar2(100) := 'MIR_REPORTER_DETAILS_ID';
        l_pk                varchar2(100) := 'MIR_REPORTER_DETAILS_ID';
        l_pk_seq            varchar2(100) := 'SEQ_MIR_REPORTER_DETAILS_PK.NEXTVAL';
        l_uniquerowcol      varchar2(100) := 'MIR_REPORTER_DETAILS_TYPE_ID';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS '
            || 'WHERE HIDE = 0 AND TABLENAME = '''
            || l_table_name
            || ''' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, '
            || 'CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, '
            || 'EXISTING, FOLLOW_UP, NULL ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN ''UPDATED'' WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN ''ADDED'' '
            || 'WHEN I.'
            || l_pk
            || ' IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME",'
 
                    -- Update 
            || ' CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN '
            || ' TO_CHAR(''UPDATE '
            || l_table_name
            || ' F SET '
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
                    --|| ' || '''' WHERE MIR_REPORTER_DETAILS_TYPE_ID = '''''' || F.MIR_REPORTER_DETAILS_TYPE_ID || '''''' AND (' 
            || ' WHERE MIR_REPORTER_DETAILS_TYPE_ID = '''''' || F.MIR_REPORTER_DETAILS_TYPE_ID || '''''' AND ('
            || l_pk
            || ' = (SELECT '
            || l_pk
            || ' FROM '
            || l_parent_table
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ')) '''
            || ') END AS "SQL_STMT", F.'
            || l_pk
            || ' FU_ID, I.'
            || l_pk
            || ' INIT_ID FROM ' dataelement2,
            l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON decode(I.'
            || l_uniquerowcol
            || ', F.'
            || l_uniquerowcol
            || ', 1, 0) = 1'
            || ' AND F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ' AND I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' WHERE I.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_init_master_id
            || ' AND INF.REVISION = '
            || l_init_revision
            || ') '
            || ' OR F.'
            || l_parent_pk
            || ' = (SELECT '
            || l_parent_pk
            || ' FROM '
            || l_parent_table
            || ' INF where INF.master_id = '
            || p_fu_master_id
            || ' AND INF.REVISION = '
            || l_fu_revision
            || ') '
            || ') UNION ALL '   dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = ''
                              || l_table_name
                              || ''
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
        order by
            unique_element_name asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement3),
                                     rec.dataelement3); 
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, debug 1 ' || rec.dataElement1);
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, debug 2 ' || rec.dataElement2);
                --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, debug 3 ' || rec.dataElement3);
            end loop;

        end if;    
        --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, l_sql after writeappend: ' || l_sql);
        l_sql := rtrim(l_sql, 'UNION ALL ');
        --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, l_sql after rtrim: ' || l_sql);
        if l_sql is not null then
            open l_subcur for l_sql;

            loop
                fetch l_subcur into l_record;
                exit when l_subcur%notfound;
                    --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, insert into GOM_FU_INTAKE_STAGING: ' || p_collection_id || l_table_name || l_record."LABEL" || l_record."COLUMNNAME" || l_record."SQL_STMT" || l_record."UPDATE" || l_record."EXISTING" || l_record."FOLLOW_UP");
                insert into gom_fu_intake_staging (
                    accepted,
                    collection_id,
                    table_name,
                    pk,
                    label,
                    columnname,
                    sql_stmt,
                    "UPDATE",
                    existing,
                    follow_up
                ) values ( null,
                           p_collection_id,
                           l_table_name,
                           gom_fu_intake_staging_seq.nextval,
                           l_record.label,
                           l_record.columnname,
                           l_record.sql_stmt,
                           l_record."UPDATE",
                           l_record.existing,
                           l_record.follow_up );
                    --LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','DEBUG: GET_SECTION_MIR_REPORTER_DETAILS_CONTACT_SQL, insert into GOM_FU_INTAKE_STAGING passed for this instance');
            end loop;

            close l_subcur;
        end if;

    end;

    procedure get_section_mir_similar_incidents_period_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_SIMILAR_INCIDENTS_PERIOD_SQL
   PURPOSE:    Populates follow-up data for the E-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := nvl(p_init_revision,
                                      gom_current_prec_revision(p_init_master_id));
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := nvl(p_fu_revision,
                                    gom_current_prec_revision(p_fu_master_id));
    -- Table column placeholders
        l_table_name        varchar2(100) := 'MIR_SIMILAR_INCIDENTS_PERIOD';
        l_pk                varchar2(100) := 'MIR_SIMILAR_INCIDENTS_PERIOD_ID';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = '''
            || l_table_name
            || ''' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, NULL ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN ''UPDATED'' WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN ''ADDED'' WHEN I.'
            || l_pk
            || ' IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.'
            || l_pk
            || ' is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.'
            || l_pk
            || ' IS NOT NULL AND I.'
            || l_pk
            || ' IS NOT NULL THEN TO_CHAR(''UPDATE '
            || l_table_name
            || ' SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE  ' || l_pk || ' = '' || I.' || l_pk || ' || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE  '
            || l_pk
            || ' = '' || I.'
            || l_pk
            || ' || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.'
            || l_pk
            || ' IS NOT NULL THEN TO_CHAR(''DELETE FROM '
            || l_table_name
            || ' WHERE '
            || l_pk
            || ' = '' || I.'
            || l_pk
            || ' || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.'
            || l_pk
            || ' IS NOT NULL THEN TO_CHAR(''INSERT INTO '
            || l_table_name
            || ' (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement2,
                    --|| LISTAGG(' || ''q''''{'' || F.' || D.COLUMNNAME, ' || ''}'''''' || '', ') || ' || ''}''''' || ')' dataElement2,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'             dataelement2,
            ''') END AS "SQL_STMT", F.'
            || l_pk
            || ' FU_ID, I.'
            || l_pk
            || ' INIT_ID FROM '
            || l_table_name
            || ' F FULL OUTER JOIN '
            || l_table_name
            || ' I ON decode(I.MIR_SIMILAR_INCIDENTS_PERIOD_TYPE_ID, F.MIR_SIMILAR_INCIDENTS_PERIOD_TYPE_ID, 1, 0) = 1 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE (F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ')'
            || ' OR (I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ')) UNION ALL ' dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = l_table_name
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
        order by
            unique_element_name asc;

    begin
        dbms_lob.createtemporary(l_sql, false);
        if
            p_init_master_id is not null
            and p_fu_master_id is not null
        then
            for rec in l_cur loop
                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement3),
                                     rec.dataelement3);

            end loop;

        end if;

        l_sql := rtrim(l_sql, 'UNION ALL ');
        open l_subcur for l_sql;

        loop
            fetch l_subcur into l_record;
            exit when l_subcur%notfound;
            insert into gom_fu_intake_staging (
                accepted,
                collection_id,
                table_name,
                pk,
                label,
                columnname,
                sql_stmt,
                "UPDATE",
                existing,
                follow_up
            ) values ( null,
                       p_collection_id,
                       l_table_name,
                       gom_fu_intake_staging_seq.nextval,
                       l_record.label,
                       l_record.columnname,
                       l_record.sql_stmt,
                       l_record."UPDATE",
                       l_record.existing,
                       l_record.follow_up );

        end loop;

        close l_subcur;
    --exception when others then LOG_DEBUG ('GET_SECTION_MIR_REPORTER_DETAILS_SQL','ERROR: GET_SECTION_MIR_SIMILAR_INCIDENTS_PERIOD_SQL, error on this sql: ' || l_sql);
    end;
-----------------------------------------
-- New tables added 2022-10-30 
-----------------------------------------
    procedure get_section_mir_device_info_distrib_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEVICE_INFO_DISTRIB_SQL
   PURPOSE:    Populates follow-up data for the MIR_DEVICE_INFO_DISTRIB	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_DEVICE_INFO_DISTRIB',
            p_parent_table   => 'MIR_DEVICE_INFO',
            p_parent_pk      => 'MIR_DEVICE_INFO_ID',
            p_pk             => 'MIR_DEVICE_INFO_DISTRIB_ID',
            p_pk_seq         => 'SEQ_MIR_DEVICE_INFO_DISTRIB_PK.NEXTVAL',
            p_uniquerowcol   => 'DISTRIB_OUTSIDE_EU'
        );
    end;

    procedure get_section_mir_device_info_gmdn_cts_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_DEVICE_INFO_GMDN_CTS_SQL
   PURPOSE:    Populates follow-up data for the GET_MIR_DEVICE_INFO_GMDN_CTS	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_DEVICE_INFO_GMDN_CTS',
            p_parent_table   => 'MIR_DEVICE_INFO',
            p_parent_pk      => 'MIR_DEVICE_INFO_ID',
            p_pk             => 'MIR_DEVICE_INFO_GMDN_CTS_ID',
            p_pk_seq         => 'SEQ_MIR_DEVICE_INFO_GMDN_CTS_PK.NEXTVAL',
            p_uniquerowcol   => 'GMDN_CT_CODE'
        );
    end;

    procedure get_section_mir_eudamed_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_EUDAMED_REF_FSCA_SQL
   PURPOSE:    Populates follow-up data for the MIR_EUDAMED_REF_FSCA	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_EUDAMED_REF_FSCA',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_EUDAMED_REF_FSCA_ID',
            p_pk_seq         => 'SEQ_MIR_EUDAMED_REF_FSCA_PK.NEXTVAL',
            p_uniquerowcol   => 'EUDAMED_REF_FSCA_VALUE'
        );
    end;

    procedure get_section_mir_psr_id_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_PSR_ID_SQL
   PURPOSE:    Populates follow-up data for the MIR_PSR_ID	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_PSR_ID',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_PSR_ID_ID',
            p_pk_seq         => 'SEQ_MIR_PSR_ID_PK.NEXTVAL',
            p_uniquerowcol   => 'PSRID_VALUE'
        );
    end;

    procedure get_section_mir_eudamed_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_EUDAMED_REF_MULTI_DEV_SQL
   PURPOSE:    Populates follow-up data for the MIR_EUDAMED_REF_MULTI_DEV	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_EUDAMED_REF_MULTI_DEV',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_EUDAMED_REF_MULTI_DEV_ID',
            p_pk_seq         => 'SEQ_MIR_EUDAMED_REF_MULTI_DEV_PK.NEXTVAL',
            p_uniquerowcol   => 'EUDAMED_REF_MULTI_DEV_VALUE'
        );
    end;

    procedure get_section_mir_mfr_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_MFR_REF_MULTI_DEV_SQL
   PURPOSE:    Populates follow-up data for the MIR_MFR_REF_FSCA	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_MFR_REF_FSCA',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_MFR_REF_FSCA_ID',
            p_pk_seq         => 'SEQ_MIR_MFR_REF_FSCA_PK.NEXTVAL',
            p_uniquerowcol   => 'MFR_REF_FSCA_VALUE'
        );
    end;

    procedure get_section_mir_nca_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/********************************IR_M**********************************************
   NAME:       GET_SECTION_MIR_NCA_REF_FSCA_SQL
   PURPOSE:    Populates follow-up data for the MIR_NCA_REF_FSCA	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_NCA_REF_FSCA',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_NCA_REF_FSCA_ID',
            p_pk_seq         => 'SEQ_MIR_NCA_REF_FSCA_PK.NEXTVAL',
            p_uniquerowcol   => 'NCA_REF_FSCA_VALUE'
        );
    end;

    procedure get_section_mir_mfr_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_MFR_REF_MULTI_DEV_SQL
   PURPOSE:    Populates follow-up data for the MIR_MFR_REF_MULTI_DEV	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_MFR_REF_MULTI_DEV',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_MFR_REF_MULTI_DEV_ID',
            p_pk_seq         => 'SEQ_MIR_MFR_REF_MULTI_DEV_PK.NEXTVAL',
            p_uniquerowcol   => 'MFR_REF_MULTI_DEV_VALUE'
        );
    end;

    procedure get_section_mir_nca_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_NCA_REF_MULTI_DEV_SQL
   PURPOSE:    Populates follow-up data for the MIR_NCA_REF_MULTI_DEV	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_NCA_REF_MULTI_DEV',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_NCA_REF_MULTI_DEV_ID',
            p_pk_seq         => 'SEQ_MIR_NCA_REF_MULTI_DEV_PK.NEXTVAL',
            p_uniquerowcol   => 'NCA_REF_MULTI_DEV_VALUE'
        );
    end;

    procedure get_section_mir_pmcfpmpf_id_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_MIR_PMCFPMPF_ID_SQL
   PURPOSE:    Populates follow-up data for the MIR_PMCFPMPF_ID	-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/

    begin
        get_section_generic_repeatable_table_sql(
            p_init_master_id => p_init_master_id,
            p_init_revision  => p_init_revision,
            p_fu_master_id   => p_fu_master_id,
            p_fu_revision    => p_fu_revision,
            p_collection_id  => p_collection_id,
            p_table_name     => 'MIR_PMCFPMPF_ID',
            p_parent_table   => 'MIR_ADMIN_INFO',
            p_parent_pk      => 'MIR_ADMIN_INFO_ID',
            p_pk             => 'MIR_PMCFPMPF_ID_ID',
            p_pk_seq         => 'SEQ_MIR_PMCFPMPF_ID_PK.NEXTVAL',
            p_uniquerowcol   => 'PMCFPMPFID_VALUE'
        );
    end;
 
-- 
-- Not used
----------------------------------
-- GET_MIR_DEV_NB_CERT_NUM_SQL
-- Not yet supported
----------------------------------
-- GET_MIR_FSCA_SQL
-- GET_MIR_PSR_SQL
-- GET_MIR_PSR_PARTICIPATING_COUNTRY_SQL
-- GET_MIR_SAE_SQL
-- GET_MIR_TREND_SQL
end;
/

