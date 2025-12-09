-- liquibase formatted sql
-- changeset HALO:1764246555648 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_validate_xml_add_tags.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_validate_xml_add_tags.sql:null:847addb1159da9694d68f3a560920a39817217d4:create

create or replace procedure halo.gom_validate_xml_add_tags (
    p_wf_task_instance_id in number
) is 
/* 
------------------------------------------------  
Purpose:           This automation validates xml against the xsd
Pre-requisite:     Step 1. The XSDs need to be loaded in GOM_XSD table 
					    2. Need to be registered in the database with one time script attached in ticket (Register_xsd.sql)
1. Fecth the xsd name from xml header 
2. validate the xml against the xsd and TAG (Valid XML or Invalid XML).
Input/Output:      p_wf_task_instance_id: Task instance to complete
-- Changes:        1.0 2022-10-11 Ajay Jain: Created  HLP-3032 Validate inbound Mail cases against MIR XSD
				   1.1 2023-03-01 Ajay Jain: HLP-3032 some comments and tweaks as per review comment and testing
------------------------------------------------  
*/
    l_master_id             number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_revision              number := gom_current_prec_revision(l_master_id);
    l_mir                   xmltype;
    l_xml_doc               clob;
    l_key                   varchar2(4000);
    l_xml_header            varchar2(1000);
    l_xsd_name              varchar2(100);
    l_valid_xml_tag_value   varchar2(20) := 'Valid XML';
    l_invalid_xml_tag_value varchar2(20) := 'Invalid XML';
begin 
    --------------------
    -- 1. Get the Inbound XML for the master id and revision
    --------------------
    begin
        select
            key
        into l_key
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

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to download MIR file',
                p_pending_jobs => 0
            );

            return;
    end;

    dbms_lob.createtemporary(l_xml_doc, false);
    l_xml_doc := gom_download_url_object_clob(l_key);
    --------------------
    -- 2. Check the XML header has a xsd name
    --------------------	
    begin
        l_xml_header := dbms_lob.substr(l_xml_doc, 300);
        l_xsd_name := trim(substr(l_xml_header,
                                  instr(l_xml_header, 'xsi:noNamespaceSchemaLocation=') + 31,
                                  instr(l_xml_header, '.xsd') + 4 - instr(l_xml_header, 'xsi:noNamespaceSchemaLocation=') - 31));

        if l_xsd_name is null then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Not a valid xml as no xsd found in the header',
                p_pending_jobs => 0
            );

            gom_add_keywords(
                p_master_id  => l_master_id,
                p_keyword    => l_invalid_xml_tag_value,
                p_context    => 'TAG',
                p_confidence => 1,
                p_update     => 1
            );

            return;
        end if;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Unable to process xml header' || sqlerrm,
                p_pending_jobs => 0
            );

            gom_add_keywords(
                p_master_id  => l_master_id,
                p_keyword    => l_invalid_xml_tag_value,
                p_context    => 'TAG',
                p_confidence => 1,
                p_update     => 1
            );

            return;
    end;
    --------------------
    -- 3. Validate the xml against the xsd
    --------------------
    begin
        l_mir := xmltype(l_xml_doc, l_xsd_name);
        l_mir.schemavalidate;
    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Failed to validate xml against XSD.' || sqlerrm,
                p_pending_jobs => 0
            );

            gom_add_keywords(
                p_master_id  => l_master_id,
                p_keyword    => l_invalid_xml_tag_value,
                p_context    => 'TAG',
                p_confidence => 1,
                p_update     => 1
            );
			-- Complete workflow step
            gom_complete_wf_step(p_wf_task_instance_id, current_date);
            return;
    end;
    -- Update the workflow history
    gom_add_keywords(
        p_master_id  => l_master_id,
        p_keyword    => l_valid_xml_tag_value,
        p_context    => 'TAG',
        p_confidence => 1,
        p_update     => 1
    );

    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Inbound XML validated successfully against XSD',
        p_pending_jobs => 0
    );  
    -- Complete workflow step
    gom_complete_wf_step(p_wf_task_instance_id, current_date);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'XML validation failed for unexpected reasons',
            p_pending_jobs => 0
        );

        gom_write_log('ERROR: GOM_VALIDATE_XML_ADD_TAGS: Unexpected error during validating xml against XSD ' || sqlerrm);
end gom_validate_xml_add_tags;
/

