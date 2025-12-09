-- liquibase formatted sql
-- changeset HALO:1764246455327 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_attachment_annotations.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_attachment_annotations.sql:null:1a5c2caf08d8b4290d17ffc94e703e0114cf7376:create

create or replace procedure halo.gom_add_attachment_annotations /******************************************************************************************************************
	File Name     : GOM_ADD_ATTACHMENT_ANNOTATIONS
	Purpose       : TO insert or update GOM_ATTACHMENT_ANNOTATIONS
	Input         : 
	Change Log    : Sudarshan Hegde,22-MAY-2023 Initial version
	******************************************************************************************************************/ (
    pi_documentid      number,
    pi_user_id         varchar2,
    pi_annotationid    varchar2,
    pi_annot_text      varchar2,
    pi_xfdfstring      varchar2,
    pi_isdeletecommand varchar2
) is
    v_errorstring varchar2(4000);
    rowcount      integer;
begin
    halo_db_logger.write_log('PDFTRON', 'HALO', 'PDFTRON', 'GOM_ADD_ATTACHMENT_ANNOTATIONS', 1,
                             'INCOMING Paramter: '
                             || pi_documentid
                             || ', '
                             || pi_user_id
                             || ', '
                             || pi_annotationid
                             || ', '
                             || pi_annot_text
                             || ', '
                             || pi_xfdfstring
                             || ', '
                             || pi_isdeletecommand);

    select
        count(*)
    into rowcount
    from
        gom_attachment_annotations
    where
        annotationid = pi_annotationid;

    if ( rowcount > 0 ) then
        if ( upper(pi_isdeletecommand) = 'TRUE' ) then
            delete from gom_attachment_annotations
            where
                annotationid = pi_annotationid;

        else
            update gom_attachment_annotations
            set
                user_id = pi_user_id,
                annot_text = pi_annot_text,
                xfdfstring = pi_xfdfstring
            where
                annotationid = pi_annotationid;

        end if;
    else
        insert into gom_attachment_annotations (
            documentid,
            user_id,
            annotationid,
            annot_text,
            xfdfstring
        ) values ( pi_documentid,
                   pi_user_id,
                   pi_annotationid,
                   pi_annot_text,
                   pi_xfdfstring );

    end if;
    /*MERGE INTO GOM_ATTACHMENT_ANNOTATIONS anno
       USING (SELECT * FROM GOM_ATTACHMENT_ANNOTATIONS
                WHERE ATTACHMENT_ID = PI_ATTACHMENT_ID) S
       ON (anno.ATTACHMENT_ID = S.ATTACHMENT_ID)
       WHEN MATCHED THEN 
           UPDATE SET anno.USERNAME = PI_USERNAME,
                  anno.ANNOT_TEXT = PI_ANNOT_TEXT,
                  anno.XFDFSTRING = PI_XFDFSTRING,
                  anno.ANNOTATIONID = PI_ANNOTATIONID
       WHEN NOT MATCHED THEN 
           INSERT (anno.ATTACHMENT_ID,
                anno.USERNAME, 
                anno.ANNOTATIONID, 
                anno.ANNOT_TEXT, 
                anno.XFDFSTRING)
             VALUES (PI_ATTACHMENT_ID,
                    PI_USERNAME, 
                    PI_ANNOTATIONID, 
                    PI_ANNOT_TEXT, 
                    PI_XFDFSTRING);*/
    commit;
exception
    /*
    WHEN EX_BUSINESS_RULE_VIOLATION THEN
    -- Stop processing the message
    RAISE;
    */
    when others then
    -- Log Unexpected error
    -- Stop processing the message
        rollback;
        v_errorstring := sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace()
                         || 'ANNOTATIONID'
                         || pi_annotationid;

        halo_db_logger.write_log('PDFTRON', 'HALO', 'PDFTRON', 'GOM_ADD_ATTACHMENT_ANNOTATIONS', 4,
                                 v_errorstring);
        raise;
end gom_add_attachment_annotations;
/

