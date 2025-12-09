-- liquibase formatted sql
-- changeset HALO:1764324936933 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_import_mir_xml.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_import_mir_xml.sql:null:a3fa30be80f0721ccf82d4bc565cf7c8ecf5b33e:create

create or replace procedure halo.gom_import_mir_xml (
    p_instance_id number
) is ------------------------------------------------  
-- Purpose:            This automator imports MIR E2B R3 files 
--                     The procedure should be made available via the automation framework. 
--                     Logic:  
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update  
-- Changes:            1.0, 2021-10-05 Created (PSP)  
--                     1.1, 2021-11-19 Changed to pass Master_ID + Revision into MIR_IMPORT_XML.IMPORT_MIR (DAL) 
--                     1.2, 2021-12-19 PSP, Updated notes details  
--                     1.3, 2022-02-04 PSP, Updated to support FSCA
------------------------------------------------   

    l_master_id       number := gom_get_instance_master_id(p_instance_id);
    l_revision        number := gom_current_prec_revision(l_master_id);
    l_binarydoc       blob;
    l_xml_doc         clob;
    l_new_master_id   number;
    l_error           clob;
    l_processed       number := 0;
    l_mir_incident_pk number;
    l_reporttype_fsca varchar2(10) := 'fsca'; -- Tag used to identify the type of report 
    l_isfsca          number;
    type cur_typ is ref cursor;
    c                 cur_typ;
    cursor l_files is
    select
        key
    from
        (
            select
                gom_s3_presigned_url(xt."Key", 1) key
            from
                gom_process_master,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                        )
                                                                           || '/'
                                                                           || get_unique_key(l_master_id, l_revision) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = l_master_id )
                and nvl(master_deactivated, 0) = 0
                and ( instr(
                    upper(xt."Key"),
                    '.XML'
                ) > 0 )
                and current_revision = 1
                and rownum = 1 -- Currently, we only support one file
        );

begin
    dbms_lob.createtemporary(l_xml_doc, false);
    for att in l_files loop
        l_xml_doc := gom_download_url_object_clob(att.key);
        if l_xml_doc is not null then 
                    
                    -- Check type
            select
                existsnode(
                    xmltype(l_xml_doc),
                    l_reporttype_fsca
                )
            into l_isfsca
            from
                dual;

            if l_isfsca = 1 then -- FSCA

                l_mir_incident_pk := mir_fsca_import_xml.import_mir_fsca(
                    p_xml       => l_xml_doc,
                    p_master_id => l_master_id,
                    p_revision  => 1
                );

            else -- MIR

                l_mir_incident_pk := mir_import_xml.import_mir(
                    p_xml       => l_xml_doc,
                    p_master_id => l_master_id,
                    p_revision  => 1
                );
            end if;

            gom_write_log('INFO: GOM_IMPORT_MIR_XML Created a new ICSR from E2B intake ('
                          || l_master_id
                          || '): '
                          || l_new_master_id
                          || '. based on XML: ' || att.key);

            l_processed := l_processed + 1;
        end if;

    end loop;   
            -- Complete step when we have actually processed a file - otherwise stay on the step 
    if l_processed > 0 then
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => null,
            p_notes        => 'Import MIR report (auto): '
                       || l_processed
                       || ' attachment processed',
            p_pending_jobs => null
        );

        gom_complete_wf_step_bot(p_instance_id);
    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'Import MIR report (auto): Please make sure, that a valid MIR XML file is attached',
            p_pending_jobs => null
        );
    end if;

    dbms_lob.freetemporary(l_xml_doc);
exception
    when others then
        l_error := substr(sqlerrm, 1, 2000);
        gom_write_log('ERROR: GOM_IMPORT_MIR_XML - Error processesing record '
                      || l_master_id
                      || ' ' || l_error);
        update gom_wf_task_instance
        set
            wf_flag_task_step = 1,
            wf_task_instance_notes = 'ERROR: GOM_IMPORT_MIR_XML: ' || l_error
        where
            wf_task_instance_id = p_instance_id;

end;
/

