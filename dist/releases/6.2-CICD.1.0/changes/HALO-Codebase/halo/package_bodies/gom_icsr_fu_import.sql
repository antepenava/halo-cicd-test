-- liquibase formatted sql
-- changeset HALO:1764246176681 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_icsr_fu_import.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_icsr_fu_import.sql:null:8bd76608baa044c1e6d256bcbc3733bdc08b259f:create

create or replace package body halo.gom_icsr_fu_import as
/******************************************************************************
   NAME:       GOM_ICSR_FU_IMPORT
   PURPOSE:    Dynamically generates SQL to populate the follow-up tables for ICSR case follow-up import handling 
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
  12.0        2024-09-05    JD                      HLP-6672: Updated GET_SECTION_F_R_SQL - join records via F_R_1 and F_R_2_2b
  11.0        2024-13-06    Dorian Habek            Added the and i.c_2_r_5 != f.c_2_r_5 join condition to prevent the updated of GOM_E2BR3_C_2_R which causes multiple primary reporters
  10.0        2024-04-19    Calogero Alaimo         HLP-8730:  GET_SECTION_F_R_SQL  Split dataElement2  into two, since it was to long.
   9.0        2024-09-04    Goran Kutlaca           HLP-8199: Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL
   8.0        2024-02-14    PSP                     HLP-8014: Added new unique element name attribute support  
   7.0        2023-12-18    PSP                     HLP-7391: Added ENTITY_ID to all procs (this is needed due to the dynamic insert into .. select construction). Updated with d.9.4.r missing initially.  
   6.0        2023-08-07    JD                      HLP-5750: Updated generation of delete and update statements to use SEQ_NUM instead of ID column
   5.0        2023-06-21    VK                      HLP-5296: Optimized GOM_ICSR_FU_IMPORT package. Removed FULL JOINS and replaced with LEFT & RIGHT JOIN UNION, replaced all statements where decode was used to show equality with =, split the queries into new dataelemets because of increased size to allow concatenation where applicable
   4.0        2023-02-19    PSP                     HLP-3819: Updated d.10.8.r and d.8.r blocks to generate SQL in three placeholders rather than two (to avoid that the total listagg exceeds size limits in PLSQL)  
   3.0        2022-10-17    Peter Stroyer Pallesen  HLP-2454: Updated to handle changed revisioning (when the SQL runs, the new revision is not yet created)
   2.0        2022-07-30    PSP                     Misc. updates and bug fixes 
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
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

    procedure get_section_c_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_C_SQL
   PURPOSE:    Populates follow-up data for the C-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_C';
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
        --''' AS "COLUMNNAME", ''UPDATE GOM_E2BR3_C SET ' || D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME  || ' || '''''' WHERE MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ''' AS "COLUMNNAME", ''UPDATE GOM_E2BR3_C SET '
            || d.columnname
            || ' = '' || ''q''''{'' || F.'
            || d.columnname
            || ' || ''}'''''
            || ' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''' AS "SQL_STMT" FROM GOM_E2BR3_C F FULL OUTER JOIN GOM_E2BR3_C I ON I.MASTER_ID = '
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
        where
                d.hide = 0
            and d.tablename = l_table_name
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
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
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_h_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_H_SQL
   PURPOSE:    Populates follow-up data for the C-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_H';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT  null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN dbms_lob.compare(EXISTING, FOLLOW_UP) = 0 THEN null else SQL_STMT END SQL_STMT, UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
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
            || ''' AS "COLUMNNAME", ''UPDATE GOM_E2BR3_H SET '
            || d.columnname
            || ' = (SELECT '
            || d.columnname
            || ' FROM GOM_E2BR3_H WHERE MASTER_ID = '
            || p_fu_master_id
            || ' AND REVISION = '
            || l_fu_revision
            || ') WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''' AS "SQL_STMT" FROM GOM_E2BR3_H F FULL OUTER JOIN GOM_E2BR3_H I ON I.MASTER_ID = '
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
            and d.tablename = 'GOM_E2BR3_H'
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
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
    end;

    procedure get_section_d_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_SQL
   PURPOSE:    Populates follow-up data for the D-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D';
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
            ''' AS "COLUMNNAME", ''UPDATE GOM_E2BR3_D SET '
            || d.columnname
            || ' = '''''' || to_char(F.'
            || d.columnname
            || ') || '''''' WHERE MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision 
        --''' AS "COLUMNNAME", ''UPDATE GOM_E2BR3_D SET ' || D.COLUMNNAME || ' = '' || ''q''''{'' || to_char(F.' || D.COLUMNNAME  || ') || ''}''''' || ' WHERE MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            || ''' AS "SQL_STMT" FROM GOM_E2BR3_D F FULL OUTER JOIN GOM_E2BR3_D I ON I.MASTER_ID = '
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
        where
                d.hide = 0
            and d.tablename = l_table_name
            and d.columnname is not null
            and d.iskey = 0
            and d.isrevision = 0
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
                                     dbms_lob.getlength(rec.dataelement1),
                                     rec.dataelement1);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement2),
                                     rec.dataelement2);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_c_5_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_C_5_1_R_SQL
   PURPOSE:    Populates follow-up data for the C_5_1_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_C_5_1_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Study registration numbers'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_5_1_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_5_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_5_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement1,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'            dataelement1,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_5_1_R F LEFT JOIN GOM_E2BR3_C_5_1_R I ON  I.C_5_1_R_1 = F.C_5_1_R_1 and I.C_5_1_R_2 = F.C_5_1_R_2'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || 'UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Study registration numbers'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_5_1_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_5_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_5_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement2,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'            dataelement2,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_5_1_R F RIGHT OUTER JOIN GOM_E2BR3_C_5_1_R I ON  I.C_5_1_R_1 = F.C_5_1_R_1 and I.C_5_1_R_2 = F.C_5_1_R_2'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL ' dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_C_5_1_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_c_5_1_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_c_5_1_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_c_1_10_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_C_1_10_R_SQL
   PURPOSE:    Populates follow-up data for the C_1_10_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_C_1_10_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT  null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Linked reports'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_1_10_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_1_10_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_1_10_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement1,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'            dataelement1,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_1_10_R F LEFT JOIN GOM_E2BR3_C_1_10_R I ON  I.C_1_10_R = F.C_1_10_R'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Linked reports'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_1_10_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_1_10_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_1_10_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement2,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'            dataelement2,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_1_10_R F RIGHT OUTER JOIN GOM_E2BR3_C_1_10_R I ON  I.C_1_10_R = F.C_1_10_R'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL ' dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_C_1_10_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_c_1_10_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_c_1_10_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_c_1_9_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_C_1_9_1_R_SQL
   PURPOSE:    Populates follow-up data for the C_1_9_1_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_C_1_9_1_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Source identifiers'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            dataelement1,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_1_9_1_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_1_9_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_1_9_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement2,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                        dataelement2,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_1_9_1_R F LEFT JOIN GOM_E2BR3_C_1_9_1_R I ON  I.C_1_9_1_R_1 = F.C_1_9_1_R_1 and I.C_1_9_1_R_2 = F.C_1_9_1_R_2'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || 'UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ''Source identifiers'' AS "LABEL", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || '', '' || ')
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || '', '' || ')
            dataelement3,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_1_9_1_R SET ' 
                    --|| LISTAGG(D.COLUMNNAME || ' = '''''' || F.' || D.COLUMNNAME, ' || '''''', ')  || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = ' || p_init_master_id || ' AND REVISION = ' || l_init_new_revision 
            ||
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_1_9_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_1_9_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', ' 
                    --|| LISTAGG(''''''' || F.' || D.COLUMNNAME, ' || '''''', ') || '||'''''')' dataElement4,
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                        dataelement4,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_1_9_1_R F RIGHT OUTER JOIN GOM_E2BR3_C_1_9_1_R I ON  I.C_1_9_1_R_1 = F.C_1_9_1_R_1 and I.C_1_9_1_R_2 = F.C_1_9_1_R_2'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '             dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_C_1_9_1_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_c_1_9_1_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_c_1_9_1_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_c_2_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_C_2_R_SQL
   PURPOSE:    Populates follow-up data for the C_2_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
   3.0        2024-13-06    Dorian Habek            Added the and i.c_2_r_5 != f.c_2_r_5 join condition to prevent the updated of GOM_E2BR3_C_2_R which causes multiple primary reporters
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_C_2_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_C_2_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement2,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_2_R SET '                       dataelement3
            ,
            listagg(d.columnname
                    || ' = '''''' || F.'
                    || d.columnname, ' || '''''', ')
            || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_2_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision                                                                                                                    dataelement4
            ,
            ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_2_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '                                                                                                                                   dataelement5
            ,
            listagg(''''''' || F.' || d.columnname, ' || '''''', ')
            || '||'''''')'                                                                                                                            dataelement6
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_2_R F LEFT JOIN GOM_E2BR3_C_2_R I ON I.C_2_R_4 = F.C_2_R_4 and i.c_2_r_5 != f.c_2_r_5 and I.C_2_R_3 = F.C_2_R_3 and I.C_2_R_1_4 = F.C_2_R_1_4'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ' dataelement8
            ,
            'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement9,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement10,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_C_2_R SET '                       dataelement11
            ,
            listagg(d.columnname
                    || ' = '''''' || F.'
                    || d.columnname, ' || '''''', ')
            || ' || '''''' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_C_2_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision                                                                                                                    dataelement12
            ,
            ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_C_2_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '                                                                                                                                   dataelement13
            ,
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                                    dataelement14
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_C_2_R F RIGHT OUTER JOIN GOM_E2BR3_C_2_R I ON I.C_2_R_4 = F.C_2_R_4 and i.c_2_r_5 != f.c_2_r_5 and I.C_2_R_3 = F.C_2_R_3 and I.C_2_R_1_4 = F.C_2_R_1_4'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement15
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_C_2_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_c_2_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_c_2_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement6),
                                     rec.dataelement6);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement8),
                                     rec.dataelement8);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement9),
                                     rec.dataelement9);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement10),
                                     rec.dataelement10);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement11),
                                     rec.dataelement11);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement12),
                                     rec.dataelement12);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement13),
                                     rec.dataelement13);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement14),
                                     rec.dataelement14);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement15),
                                     rec.dataelement15);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_d_7_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_7_1_R_SQL
   PURPOSE:    Populates follow-up data for the D_7_1_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_7_1_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_7_1_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_7_1_R SET ' dataelement1
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_7_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_7_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement2
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_7_1_R F LEFT JOIN GOM_E2BR3_D_7_1_R I ON I.D_7_1_R_1B = F.D_7_1_R_1B and I.D_7_1_R_2 = F.D_7_1_R_2 AND I.D_7_1_R_4 = F.D_7_1_R_4 AND I.D_7_1_R_3 = F.D_7_1_R_3 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_7_1_R SET ' dataelement3
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_7_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_7_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement4
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_7_1_R F RIGHT OUTER JOIN GOM_E2BR3_D_7_1_R I ON I.D_7_1_R_1B = F.D_7_1_R_1B and I.D_7_1_R_2 = F.D_7_1_R_2 AND I.D_7_1_R_4 = F.D_7_1_R_4 AND I.D_7_1_R_3 = F.D_7_1_R_3 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                     dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_7_1_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_7_1_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_7_1_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_D_7_1_R_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_d_8_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_8_R_SQL
   PURPOSE:    Populates follow-up data for the D_8_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   1.1        2022-04-18    Peter Stroyer Pallesen  Fixed table ref. bug
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_8_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_8_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, NULL ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID  FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE '
            || l_table_name
            || ' SET '             dataelement2,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision dataelement3,
            ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_8_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_8_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                 dataelement4,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_8_R F LEFT JOIN GOM_E2BR3_D_8_R I ON I.D_8_R_1 = F.D_8_R_1 and I.D_8_R_4 = F.D_8_R_4 AND I.D_8_R_5 = F.D_8_R_5 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement5,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE '
            || l_table_name
            || ' SET '             dataelement6,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision dataelement7,
            ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_8_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_8_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                 dataelement8,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_8_R F RIGHT OUTER JOIN GOM_E2BR3_D_8_R I ON I.D_8_R_1 = F.D_8_R_1 and I.D_8_R_4 = F.D_8_R_4 AND I.D_8_R_5 = F.D_8_R_5 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '      dataelement9
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_8_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_8_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_8_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement6),
                                     rec.dataelement6);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement7),
                                     rec.dataelement7);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement8),
                                     rec.dataelement8);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement9),
                                     rec.dataelement9);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_D_8_R_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_f_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_F_R_SQL
   PURPOSE:    Populates follow-up data for the F_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   1.1        2023-06-21    Vedran KatuÅ¡iÄ‡          HLP-4820 Removed FULL OUTER JOIN from the query and replaced with LEFT + RIGHT join union to boost performance
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
   3.0        2024-09-05    JD                      HLP-6672: Updated GET_SECTION_F_R_SQL - join records via F_R_1 and F_R_2_2b
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_F_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_F_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_F_R SET '                         dataelement1
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_F_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_F_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '                                                                                                                                   dataelement2
            ,
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'
            || ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_F_R F LEFT JOIN GOM_E2BR3_F_R I ON nvl(I.F_R_1,''-1'') = nvl(F.F_R_1,''-1'') and I.F_R_2_2b = F.F_R_2_2b'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || 'UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ' dataelement3
            ,
            'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_F_R SET '                         dataelement4
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_F_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_F_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '                                                                                                                                   dataelement5
            ,
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'
            || ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_F_R F RIGHT OUTER JOIN GOM_E2BR3_F_R I ON nvl(I.F_R_1,''-1'') = nvl(F.F_R_1,''-1'') and I.F_R_2_2b = F.F_R_2_2b'
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement6
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_F_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_f_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_f_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement6),
                                     rec.dataelement6);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    end;

    procedure get_section_d_9_2_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_9_2_R_SQL
   PURPOSE:    Populates follow-up data for the D_9_2_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_9_2_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK,  (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_9_2_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_9_2_R SET ' dataelement1
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_9_2_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_9_2_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement2
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_9_2_R F LEFT JOIN GOM_E2BR3_D_9_2_R I ON I.D_9_2_R_1B = F.D_9_2_R_1B and I.D_9_2_R_2 = F.D_9_2_R_2 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_9_2_R SET ' dataelement3
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_9_2_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_9_2_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement4
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_9_2_R F RIGHT OUTER JOIN GOM_E2BR3_D_9_2_R I ON I.D_9_2_R_1B = F.D_9_2_R_1B and I.D_9_2_R_2 = F.D_9_2_R_2 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                     dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_9_2_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_9_2_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_9_2_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_D_9_2_R_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_d_9_4_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_9_4_R_SQL
   PURPOSE:    Populates follow-up data for the D_9_4_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_9_4_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK,   (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_9_4_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, NULL ACCEPTED , '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_9_4_R SET ' dataelement1
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_9_4_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_9_4_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement2
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_9_4_R F LEFT JOIN GOM_E2BR3_D_9_4_R I ON I.D_9_4_R_1B = F.D_9_4_R_1B and I.D_9_4_R_2 = F.D_9_4_R_2 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_9_4_R SET ' dataelement3
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_9_4_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_9_4_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                dataelement4
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_9_4_R F RIGHT OUTER JOIN GOM_E2BR3_D_9_4_R I ON I.D_9_4_R_1B = F.D_9_4_R_1B and I.D_9_4_R_2 = F.D_9_4_R_2 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                     dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_9_4_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_9_4_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_9_4_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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

            exit when l_subcur%notfound;
        end loop;

        close l_subcur;
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_D_9_4_R_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_d_10_7_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_10_7_1_R_SQL
   PURPOSE:    Populates follow-up data for the D_10_7_1_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_10_7_1_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_10_7_1_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_10_7_1_R SET ' dataelement1
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_10_7_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_10_7_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                   dataelement2
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_10_7_1_R F LEFT JOIN GOM_E2BR3_D_10_7_1_R I ON I.D_10_7_1_R_1B = F.D_10_7_1_R_1B and I.D_10_7_1_R_2 = F.D_10_7_1_R_2 and I.D_10_7_1_R_4 = F.D_10_7_1_R_4 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_10_7_1_R SET ' dataelement3
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_10_7_1_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_10_7_1_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                   dataelement4
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_10_7_1_R F RIGHT OUTER JOIN GOM_E2BR3_D_10_7_1_R I ON I.D_10_7_1_R_1B = F.D_10_7_1_R_1B and I.D_10_7_1_R_2 = F.D_10_7_1_R_2 and I.D_10_7_1_R_4 = F.D_10_7_1_R_4 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                        dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_10_7_1_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_10_7_1_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_10_7_1_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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
    end;

    procedure get_section_d_10_8_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_D_10_8_R_SQL
   PURPOSE:    Populates follow-up data for the D_10_8_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
   2.0        2024-09-04    Goran Kutlaca           Implemented alternative quoting mechanism with q'{ ... }' to enable special characters, among which apostrophes, in dynamic SQL (HLP-8199)
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_D_10_8_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_D_10_8_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement1,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_10_8_R SET '                    dataelement2
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision                                                                                                                    dataelement3
            ,
            ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_10_8_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_10_8_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                                    dataelement4
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_10_8_R F LEFT JOIN GOM_E2BR3_D_10_8_R I ON I.D_10_8_R_1 = F.D_10_8_R_1 and I.D_10_8_R_4 = F.D_10_8_R_4 and I.D_10_8_R_5 = F.D_10_8_R_5 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", ' dataelement5
            ,
            'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement6,
            ' END "EXISTING", CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement7,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN TO_CHAR(''UPDATE GOM_E2BR3_D_10_8_R SET '                    dataelement8
            ,
            listagg(d.columnname
                    || ' = '' || ''q''''{'' || F.'
                    || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ' WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision                                                                                                                    dataelement9
            ,
            ''') WHEN I.ID IS NOT NULL THEN TO_CHAR(''DELETE FROM GOM_E2BR3_D_10_8_R WHERE SEQ_NUM = '' || I.SEQ_NUM || '' AND MASTER_ID = '
            || p_init_master_id
            || ' AND REVISION = '
            || l_init_new_revision
            || ''') WHEN F.ID IS NOT NULL THEN TO_CHAR(''INSERT INTO GOM_E2BR3_D_10_8_R (MASTER_ID, REVISION, '
            ||
            listagg(d.columnname, ', ')
            || ') VALUES ('
            || p_init_master_id
            || ', '
            || l_init_new_revision
            || ', '
            ||
            listagg(''' || ''q''''{'' || F.' || d.columnname, ' || ''}'''''' || '', ')
            || ' || ''}'''''
            || ')'                                                                                                                                    dataelement10
            ,
            ''') END AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_D_10_8_R F RIGHT OUTER JOIN GOM_E2BR3_D_10_8_R I ON I.D_10_8_R_1 = F.D_10_8_R_1 and I.D_10_8_R_4 = F.D_10_8_R_4 and I.D_10_8_R_5 = F.D_10_8_R_5 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement11
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_D_10_8_R'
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

            /*set seq_num in target case if not populated*/
            merge into gom_e2br3_d_10_8_r tgt
            using (
                select
                    r.id,
                    row_number()
                    over(partition by r.master_id, r.revision
                         order by
                             r.id
                    ) rn
                from
                    gom_e2br3_d_10_8_r r
                where
                        r.master_id = p_init_master_id
                    and r.revision = l_init_revision
            ) src on ( src.id = tgt.id )
            when matched then update
            set tgt.seq_num = src.rn
            where
                tgt.seq_num is null;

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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement6),
                                     rec.dataelement6);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement7),
                                     rec.dataelement7);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement8),
                                     rec.dataelement8);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement9),
                                     rec.dataelement9);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement10),
                                     rec.dataelement10);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement11),
                                     rec.dataelement11);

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
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_D_10_8_R_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_e_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_E_SQL
   PURPOSE:    Populates follow-up data for the E-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_E';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_E'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, ' dataelement1
            ,
            sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement2
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement3,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_E F LEFT JOIN GOM_E2BR3_E I ON I.E_I_1_2 = F.E_I_1_2 AND I.E_I_2_1B = F.E_I_2_1B  AND I.E_I_4 = F.E_I_4 ' dataelement4
            ,
            ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement5
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            dataelement6,
            ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_E F RIGHT OUTER JOIN GOM_E2BR3_E I ON I.E_I_1_2 = F.E_I_1_2 AND I.E_I_2_1B = F.E_I_2_1B  AND I.E_I_4 = F.E_I_4 ' dataelement7
            ,
            ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement8
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_E'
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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement6),
                                     rec.dataelement6);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement7),
                                     rec.dataelement7);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement8),
                                     rec.dataelement8);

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
    --exception when others then GOM_WRITE_LOG('ERROR: GET_SECTION_E_SQL, error on this sql: ' || l_sql);
    end;

    procedure get_section_g_k_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_G_K_SQL
   PURPOSE:    Populates follow-up data for the E-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_G_K';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_G_K'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement1
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K F LEFT JOIN GOM_E2BR3_G_K I ON I.G_K_1 = F.G_K_1 AND I.G_K_2_2 = F.G_K_2_2  '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision                                                                                                                          dataelement2
            ,
            ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement3
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K F RIGHT OUTER JOIN GOM_E2BR3_G_K I ON I.G_K_1 = F.G_K_1 AND I.G_K_2_2 = F.G_K_2_2  ' dataelement4
            ,
            ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_G_K'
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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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
    end;

    procedure get_section_g_k_9_i_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_G_K_9_I_SQL
   PURPOSE:    Populates follow-up data for the G_K_9_I-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_G_K_9_I';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_G_K_9_I'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement1
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_9_I F LEFT JOIN GOM_E2BR3_G_K_9_I I ON (select g.g_k_2_2 from gom_e2br3_g_k g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.product_id where r.id = i.id) '
            || ' = (select g.g_k_2_2 from gom_e2br3_g_k g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.product_id where r.id = f.id) '
            || ' AND (select g.E_I_2_1B from gom_e2br3_e g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.event_id where r.id = f.id ) '
            || ' = (select g.E_I_2_1B from gom_e2br3_e g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.event_id where r.id = i.id) ' dataelement2
            ,
            ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' AND I.G_K_9_I_2_R_1 = F.G_K_9_I_2_R_1 AND I.G_K_9_I_2_R_3 = F.G_K_9_I_2_R_3  AND I.G_K_9_I_2_R_2 = F.G_K_9_I_2_R_2 '
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement3
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL AS "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_9_I F RIGHT OUTER JOIN GOM_E2BR3_G_K_9_I I ON (select g.g_k_2_2 from gom_e2br3_g_k g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.product_id where r.id = i.id) '
            || ' = (select g.g_k_2_2 from gom_e2br3_g_k g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.product_id where r.id = f.id) '
            || ' AND (select g.E_I_2_1B from gom_e2br3_e g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.event_id where r.id = f.id ) '
            || ' = (select g.E_I_2_1B from gom_e2br3_e g join gom_e2br3_g_k_9_i r on r.master_id = g.master_id and g.revision = r.revision and g.id = r.event_id where r.id = i.id) '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' AND I.G_K_9_I_2_R_1 = F.G_K_9_I_2_R_1 AND I.G_K_9_I_2_R_3 = F.G_K_9_I_2_R_3  AND I.G_K_9_I_2_R_2 = F.G_K_9_I_2_R_2 '
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement4
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_G_K_9_I'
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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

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
    end;

    procedure get_section_g_k_7_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_G_K_7_R_SQL
   PURPOSE:    Populates follow-up data for the G_K_7_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_G_K_7_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_G_K_7_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", ' dataelement1,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_7_R F LEFT JOIN GOM_E2BR3_G_K_7_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_7_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_7_R r on g.id = r.product_id where r.id = f.id) AND I.G_K_7_R_2B = F.G_K_7_R_2B '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", ' dataelement2,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_7_R F RIGHT OUTER JOIN GOM_E2BR3_G_K_7_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_7_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_7_R r on g.id = r.product_id where r.id = f.id) AND I.G_K_7_R_2B = F.G_K_7_R_2B '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '      dataelement3
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_G_K_7_R'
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
    end;

    procedure get_section_g_k_2_3_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_G_K_2_3_R_SQL
   PURPOSE:    Populates follow-up data for the G_K_2_3_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_G_K_2_3_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_G_K_2_3_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", ' dataelement1,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_2_3_R F LEFT JOIN GOM_E2BR3_G_K_2_3_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_2_3_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_2_3_R r on g.id = r.product_id where r.id = f.id) AND I.G_K_2_3_R_1 = F.G_K_2_3_R_1 AND I.G_K_2_3_R_3A = F.G_K_2_3_R_3A '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision     dataelement2,
            ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", ' dataelement3,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_2_3_R F RIGHT OUTER JOIN GOM_E2BR3_G_K_2_3_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_2_3_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_2_3_R r on g.id = r.product_id where r.id = f.id) AND I.G_K_2_3_R_1 = F.G_K_2_3_R_1 AND I.G_K_2_3_R_3A = F.G_K_2_3_R_3A '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '      dataelement4
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_G_K_2_3_R'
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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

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
    end;

    procedure get_section_g_k_4_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    ) as 
/******************************************************************************
   NAME:       GET_SECTION_G_K_4_R_SQL
   PURPOSE:    Populates follow-up data for the G_K_4_R-section
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
        l_sql               clob;
        l_init_revision     number := gom_current_prec_revision(p_init_master_id);
        l_init_new_revision number := l_init_revision + 1;
        l_fu_revision       number := gom_current_prec_revision(p_fu_master_id);
    -- Table column placeholders
        l_table_name        varchar2(100) := 'GOM_E2BR3_G_K_4_R';
        l_record            gom_fu_intake_staging%rowtype;
        type l_curtype is ref cursor;
        l_subcur            l_curtype;
        cursor l_cur is
        select
            'SELECT null COLLECTION_ID, null TABLE_NAME, null PK, (SELECT LISTAGG(DESCRIPTION, ''<BR>'') WITHIN GROUP (ORDER BY UNIQUE_ELEMENT_NAME ASC) FROM VIEW_DATAELEMENTS WHERE HIDE = 0 AND TABLENAME = ''GOM_E2BR3_G_K_4_R'' AND COLUMNNAME IS NOT NULL AND ISKEY = 0 AND ISREVISION = 0) LABEL, COLUMNNAME, CASE WHEN EXISTING = FOLLOW_UP  OR (EXISTING IS NULL AND FOLLOW_UP IS NULL) THEN null else SQL_STMT END SQL_STMT, CASE WHEN EXISTING = FOLLOW_UP then null else UPDATED END UPDATED, EXISTING, FOLLOW_UP, null ACCEPTED, '
            || sys_context('halo_ctx', 'HALO_ENTITY_ID')
            || ' ENTITY_ID FROM (Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement1
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_4_R F LEFT JOIN GOM_E2BR3_G_K_4_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_4_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_4_R r on g.id = r.product_id where r.id = f.id) and '
            || ' I.G_K_4_R_1a = F.G_K_4_R_1a and I.G_K_4_R_1b = F.G_K_4_R_1b and I.G_K_4_R_2 =  F.G_K_4_R_2 and I.G_K_4_R_3 = F.G_K_4_R_3 and I.G_K_4_R_4 = F.G_K_4_R_4 and I.G_K_4_R_7 = F.G_K_4_R_7 '
            || ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision                                                                                                                        dataelement2
            ,
            ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' UNION Select CASE WHEN F.ID IS NOT NULL AND I.ID IS NOT NULL THEN ''UPDATED'' WHEN F.ID IS NOT NULL THEN ''ADDED'' WHEN I.ID IS NOT NULL THEN ''REMOVED'' ELSE NULL END AS "UPDATED", '
            || 'CASE WHEN I.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'I.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "EXISTING", '                                                                                                                    dataelement3
            ,
            'CASE WHEN F.ID is not null then '
            ||
            listagg(get_decoded_col_sql(d.filter, 'F.' || d.columnname),
                    ' || ''<br>'' || ') within group(
                order by
                    d.columnname
                )
            || ' END "FOLLOW_UP", '''
            ||
            listagg(d.columnname, ', ')
            || ''' AS "COLUMNNAME", NULL "SQL_STMT", F.ID FU_ID, I.ID INIT_ID FROM GOM_E2BR3_G_K_4_R F RIGHT OUTER JOIN GOM_E2BR3_G_K_4_R I ON (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_4_R r on g.id = r.product_id where r.id = i.id) = '
            || ' (select g.g_k_2_2 from gom_e2br3_g_k g join GOM_E2BR3_G_K_4_R r on g.id = r.product_id where r.id = f.id) and '
            || ' I.G_K_4_R_1a = F.G_K_4_R_1a and I.G_K_4_R_1b = F.G_K_4_R_1b and I.G_K_4_R_2 =  F.G_K_4_R_2 and I.G_K_4_R_3 = F.G_K_4_R_3 and I.G_K_4_R_4 = F.G_K_4_R_4 and I.G_K_4_R_7 = F.G_K_4_R_7 ' dataelement4
            ,
            ' AND I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ' AND F.MASTER_ID = '
            || p_fu_master_id
            || ' AND F.REVISION = '
            || l_fu_revision
            || ' WHERE I.MASTER_ID = '
            || p_init_master_id
            || ' AND I.REVISION = '
            || l_init_revision
            || ') UNION ALL '                                                                                                                         dataelement5
        from
            view_dataelements d
        where
                d.hide = 0
            and d.tablename = 'GOM_E2BR3_G_K_4_R'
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

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement4),
                                     rec.dataelement4);

                dbms_lob.writeappend(l_sql,
                                     dbms_lob.getlength(rec.dataelement5),
                                     rec.dataelement5);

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
    end;

end;
/

