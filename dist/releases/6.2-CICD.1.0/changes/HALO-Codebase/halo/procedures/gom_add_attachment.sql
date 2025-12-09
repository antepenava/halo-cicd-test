-- liquibase formatted sql
-- changeset HALO:1764324910289 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_attachment.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_attachment.sql:null:89fa7c4276634f63cdf78d7bd7b4a8b3c037b320:create

create or replace procedure halo.gom_add_attachment (
    p_master_id            in number,
    p_revision             in number,
    p_object_store_ref_key in varchar2 default null, -- If not provided, this value is defaulted to store in the current revision, root folder of the case attachment storage  
    p_filename             in varchar2,
    p_title                in varchar2,
    p_description          in varchar2 default null,
    p_author               in varchar2 default null,
    p_comments             in varchar2 default null,
    p_related_narrative    in clob default null,
    p_blob                 in blob,
    p_id                   out number
) is  
------------------------------------------------  
-- Purpose:           This procedure uploads files to AWS S3 and creates a record in the general attachment metadata-table 
-- Input/Output:       
-- Changes:            1.0 2021-08-26, Created (PSP)   JIRA-HAL-37
--                     1.1 2022-08-06, PSP Updated / rearranged order to update metadata first (this makes it more robust in case of errors)  
--                     1.2, 2022-08-15, PSP, HLP-841: Updated to support auto-calc. of the object_store_ref (general improvement to make the PROC usefull in a broader context)
--                     1.3, 2023-03-07, PSP, HLP-4110: Added support for on prem. attachments
--                     1.4, 2023-04-19, PSP, HLP-4678: Added title in the "already exists"
--                     1.5, 2023-07-28, SB, Added escaping of Windows not allowed characters (*/:<>?\|).
--                     1.6, 2024-06-26, GK, Adding the new column FILE_SIZE in the GOM_ATTACHMENT table (CUST-732)  
--                     1.7, 2024-11-29  DH, adding attachment type pdf if the attachment is pdf (HLP-11220)
------------------------------------------------   
    l_id                  number;
    l_filename            varchar2(4000);
    l_title               varchar2(4000);
    l_object_store_ref    varchar2(4000) := p_object_store_ref_key;
    l_unique_filename     varchar2(4000);
    l_unique_title        varchar2(4000);
    l_name_part           varchar2(4000);
    l_extension           varchar2(10);
    l_count               number := 1;
    l_object_store_folder varchar2(4000);
    l_name_part_title     varchar2(4000);
    l_extension_title     varchar2(4000);
    l_description         varchar2(200);
    l_type                varchar2(100);
begin
    l_filename := regexp_replace(p_filename, '[*/:<>?\|]', '_');
    l_title := regexp_replace(p_title, '[*/:<>?\|]', '_');
	 -- Splitting filename into name part and extension part
    l_extension := regexp_substr(l_filename, '\.[^\.]+$'); -- Extension with the dot

    if l_extension is null then
        l_name_part := l_filename; -- Name part before the last dot
    else
        l_name_part := regexp_substr(l_filename, '(.+)\.[^\.]+', 1, 1, null,
                                     1);
    end if;
    
    -- Split title
    l_extension_title := regexp_substr(l_title, '\.[^\.]+$');
    if l_extension_title is null then
        l_name_part_title := l_title; -- Name part before the last dot
    else
        l_name_part_title := regexp_substr(l_title, '(.+)\.[^\.]+', 1, 1, null,
                                           1);
    end if;

    if l_extension is null then
        l_extension := '';
    end if;
    if l_extension_title is null then
        l_extension_title := '';
    end if;
    l_unique_filename := l_name_part || l_extension;
    l_unique_title := l_name_part_title || l_extension_title;
   
    -- Set the folder to the current revision, root folder of the case
    if l_object_store_ref is null then
        l_object_store_ref := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                              || '/'
                              || get_unique_key(p_master_id)
                              || '/'
                              || l_unique_filename;
    end if;
	 -- Upload the file to get the storage location
    l_object_store_folder := substr(l_object_store_ref,
                                    1,
                                    instr(l_object_store_ref, '/', -1));

    loop
        begin
        -- Check if file (or lit. reference) already exists
            select
                id
            into l_id
            from
                gom_attachment
            where
                    master_id = p_master_id
                and revision = p_revision
                and ( filename = l_unique_filename
                      or ( filename is null
                           and title = l_unique_title ) );

            l_unique_filename := l_name_part
                                 || ' ('
                                 || to_char(l_count)
                                 || ')'
                                 || l_extension;

            l_unique_title := l_name_part_title
                              || ' ('
                              || to_char(l_count)
                              || ')'
                              || l_extension;

            l_count := l_count + 1;
            
            -- Update object store reference with new filename
            if l_object_store_ref is not null then
                l_object_store_ref := l_object_store_folder || l_unique_filename;
            end if;
        exception
            when no_data_found then
                l_id := null;
                exit;
        end;
    end loop;

    begin
        select
            lv_charval3
        into l_type
        from
            gom_lv
        where
                lv_refid = 1001
            and lower('.' || substr(p_filename,
                                    instr(p_filename, '.') + 1)) = lv_charval1
            and lv_charval3 is not null;

    exception
        when no_data_found then
            l_type := null;
    end;

    l_description := p_description;
    if
        l_description is null
        and l_type is not null
    then
        l_description := l_type;
    end if;
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ADD_ATTACHMENT', 2,
                             'INFO: GOM_ADD_ATTACHMENT - description - ' || l_description); 

    -- Only add a new metadata record, if the record is not already there.
    if l_id is null then
        p_id := gom_attachments_seq.nextval;
        insert into gom_attachment (
            id,
            master_id,
            revision,
            object_store_ref_key,
            filename,
            title,
            description,
            author,
            comments,
            related_narrative,
            file_size
        ) values ( p_id,
                   p_master_id,
                   p_revision,
                   l_object_store_ref,
                   l_unique_filename,
                   l_unique_title,
                   l_description,
                   p_author,
                   p_comments,
                   p_related_narrative,
                   dbms_lob.getlength(p_blob) );

    else
        update gom_attachment
        set
            object_store_ref_key = l_object_store_ref,
            title = l_title,
            description = l_description,
            author = p_author,
            comments = p_comments,
            related_narrative = p_related_narrative,
            file_size = dbms_lob.getlength(p_blob)
        where
            id = l_id;

    end if;

    -- Add to filesystem / s3

    if p_blob is not null then
        begin
            if gom_get_common_profile_value('Attachments', 'Attachment storage type') = 'On premise' then    
               -- On premise / filesystem storage via API

                gom_upload_on_prem_object_blob(
                    p_blobfile => p_blob,
                    p_filename => l_unique_filename,
                    p_folder   => substr(l_object_store_ref,
                                       1,
                                       instr(l_object_store_ref, '/', -1))
                );

            else
                -- standard S3 storage
                gom_upload_s3_object_blob(p_blob,
                                          l_unique_filename,
                                          substr(l_object_store_ref,
                                                 1,
                                                 instr(l_object_store_ref, '/', -1)));  -- Remove trailing "/" - this is handling addition of "folders" which in S3 are essentially empty files
            end if;

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_ADD_ATTACHMENT', 4,
                                         'ERROR: GOM_ADD_ATTACHMENT - error during upload to file storage - ' || sqlerrm);

                return;
        end;
    end if;

exception
    when others then
        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_ADD_ATTACHMENT',
                                 4,
                                 'ERROR: GOM_ADD_ATTACHMENT - general error - '
                                 || sqlerrm
                                 || ' '
                                 || dbms_utility.format_error_backtrace());
end gom_add_attachment;
/

