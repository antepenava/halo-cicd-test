-- liquibase formatted sql
-- changeset HALO:1764324681490 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_annotations.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_annotations.sql:null:400fa1f7d2aee12eea3cd2dae6f64bc3bae01e54:create

create or replace package body halo.gom_annotations as

/******************************************************************************
   NAME:       GOM_ANNOTATIONS
   PURPOSE:    Creation of seperate files for Annotation/Redaction. After NLP extraction, procedure insert annotations, 
                inserts the extracted text from NLP as annotations/redactions to PDF document
                If there are private dataelements, those will be redacted.
                Procedure get annotations fetches annotations from PDF inserted by procedure or by user on the Apryse.
                Procedure prepare online annotation is used to display PDF document using Apryse on side by side functionality.
                
   AUTHOR:     Dorian Habek
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/06/27  DH     1. Created this package
   1.1        2024/07/30  DH     1.1 Modify the procedures to work with presigned urls instead accesing directly to s3 via key
   1.2        2024/11/12  GK         Updated the gom_create_file_for_annotation procedure, so that it doesn't create files when there are no annotations extracted by NLP in metadata. Proper message is also written in task notes. Error message is written in task notes on error, with raised flag.
   1.3        2025/01/30  GK         HLP-11976
                                     1. Made that source document fetches avoid documents with filenames like 'DuplicateSearchResult_%'
                                     2. Made a change that LV_CHARVAL1 column instead of dataelement_name is passed to the gom_field_display_filter function
******************************************************************************/

    procedure gom_insert_annotations (
        p_instance_id number
    ) as

        l_api             varchar2(1000);
        l_xapikey         varchar2(1000);
        l_filename_output varchar2(4000);
        l_response        clob;
        l_id              number;
        l_key             varchar2(100);
        v_master_id       number;
        v_revision        number;
        r_l_pairs         clob;
        l_bucket          varchar2(100);
        l_ann_get_url     varchar2(4000);
        l_red_get_url     varchar2(4000);
        l_ann_post_url    varchar2(4000);
        l_red_post_url    varchar2(4000);
        type r_search is record (
                v_search      varchar2(255),
                v_dataelement varchar2(255)
        );
        type t_search is
            table of r_search;
        l_v_pairs         t_search;
    
    --select source document    
        cursor att_cur is
        select
            id,
            object_store_ref_key,
            description,
            filename,
            master_id
        from
            gom_attachment
        where
                master_id = v_master_id
            and revision = v_revision
            and filename not like 'DuplicateSearchResult_%' -- HLP-11976
            ;

    begin
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
        l_xapikey := gom_decrypt(gom_get_common_profile_value('Annotations Key', 'API_KEY'));
        l_api := gom_get_common_profile_value('Insert Annotations', 'URL_API');
        v_master_id := gom_get_instance_master_id(p_instance_id);
        v_revision := gom_current_prec_revision(v_master_id);
        halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_insert_annotations', 1,
                                 'Case ID: ' || v_master_id);

        for i in att_cur loop
        
        --make sure the source document is going through and document type is pdf
            if
                i.description = 'application/pdf'
                and (
                    i.filename not like '%ANNOTATED%'
                    and i.filename not like '%REDACTED%'
                )
            then
            
            --make an array for sending pairs of annotation string,dataelement and is_private
                        --select different types of urls
                select
                    replace(
                        gom_s3_presigned_url(
                            p_object => replace(i.object_store_ref_key, '.pdf', '_ANNOTATED.pdf'),
                            p_type   => 'GET'
                        ),
                        '"'
                    ) --GET METHOD
                into l_ann_get_url
                from
                    dual;

                select
                    replace(
                        gom_s3_presigned_url(
                            p_object => replace(i.object_store_ref_key, '.pdf', '_ANNOTATED.pdf'),
                            p_type   => 'POST'
                        ),
                        '"'
                    )--POST METHOD
                into l_ann_post_url
                from
                    dual; 
            --get pairs information
            
            
                --select different types of urls
                select
                    replace(
                        gom_s3_presigned_url(
                            p_object => replace(i.object_store_ref_key, '.pdf', '_REDACTED.pdf'),
                            p_type   => 'GET'
                        ),
                        '"'
                    )--GET METHOD
                into l_red_get_url
                from
                    dual;

                select
                    replace(
                        gom_s3_presigned_url(
                            p_object => replace(i.object_store_ref_key, '.pdf', '_REDACTED.pdf'),
                            p_type   => 'POST'
                        ),
                        '"'
                    )--POST METHOD
                into l_red_post_url
                from
                    dual;

                r_l_pairs := null;
            --send unique_dataelment_name to lambda for title insert but select the dataelement name to get pagename for color mapping on lambda
                for j in (
                    select distinct
                        dbms_lob.substr(annotation_string, 1000, 1) annotation_string,
                        nvl(glv.lv_charval3, dataelement_name)      as unique_dataelement,
                        glv.lv_charval1,
                        case
                            when glv.lv_charval1 like 'P1%_%'
                                 or glv.lv_charval1 like 'P2%_%'
                                 or glv.lv_charval1 like 'P3%_%'
                                 or glv.lv_charval1 like 'P4%_%'
                                 or glv.lv_charval1 like 'P5%_%'
                                 or glv.lv_charval1 like 'P6%_%'
                                 or glv.lv_charval1 like 'P7%_%'
                                 or glv.lv_charval1 like 'P8%_%'
                                 or glv.lv_charval1 like 'P9%_%' then
                                to_number(substr(glv.lv_charval1,
                                                 2,
                                                 instr(glv.lv_charval1, '_', 1, 1) - 2) default null on conversion error)
                            when dataelement_name like 'P1%_%'
                                 or dataelement_name like 'P2%_%'
                                 or dataelement_name like 'P3%_%'
                                 or dataelement_name like 'P4%_%'
                                 or dataelement_name like 'P5%_%'
                                 or dataelement_name like 'P6%_%'
                                 or dataelement_name like 'P7%_%'
                                 or dataelement_name like 'P8%_%'
                                 or dataelement_name like 'P9%_%' then
                                to_number(substr(dataelement_name,
                                                 2,
                                                 instr(dataelement_name, '_', 1, 1) - 2) default null on conversion error)
                            else
                                null
                        end                                         dataelement_page,
                        gom_field_display_filter(
                            p_itemname  => glv.lv_charval1,
                            p_privacy   => 0,
                            p_master_id => v_master_id
                        )                                           as "is_private" -- HLP-11976
                    from
                        gom_pdf_annotations
                        left join gom_lv glv on ( glv.lv_refid = 103
                                                  and glv.lv_charval3 = dataelement_name )
                    where
                            attachment_id = i.id
                        and master_id = v_master_id
                        and revision = v_revision
                        and annotation_string not like '%@%' -- todo, replace illegal characters, " is present
                        and length(annotation_string) < 100
                ) loop
                    halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_insert_annotations', 1,
                                             'test: ' || j.annotation_string);

                    r_l_pairs := r_l_pairs
                                 || '{"search_string": "'
                                 || j.annotation_string
                                 || '", "dataelement_name": "'
                                 || j.unique_dataelement
                                 || '", "dataelement_page": "'
                                 || j.dataelement_page
                                 || '" , "is_private": '
                                 || j."is_private"
                                 || '}';

                    if length(r_l_pairs) > 3000 then
                        r_l_pairs := '['
                                     || r_l_pairs
                                     || ']';
                        apex_web_service.g_request_headers.delete();
                        apex_web_service.g_request_headers(1).name := 'x-api-key';
                        apex_web_service.g_request_headers(1).value := l_xapikey;
                  --send response
                        l_response := apex_web_service.make_rest_request(
                            p_url         => l_api,
                            p_body        => '{'
                                      || '"post_url": "'
                                      || l_ann_post_url
                                      || '", '
                                      || '"get_url": "'
                                      || l_ann_get_url
                                      || '", '
                                      || '"pairs": '
                                      || r_l_pairs
                                      || ', '
                                      || '"bucket": "'
                                      || l_bucket
                                      || '"'
                                      || '}',
                            p_http_method => 'POST'
                        );
                  
                      
                  --insert the response    
                        insert into gom_pdf_annotation_extracts (
                            attachment_id,
                            json_response,
                            key
                        ) values ( i.id,
                                   l_response,
                                   r_l_pairs );
                  
                  
                  --redacted
                        apex_web_service.g_request_headers.delete();
                        apex_web_service.g_request_headers(1).name := 'x-api-key';
                        apex_web_service.g_request_headers(1).value := l_xapikey;
                    
                    --send response
                        l_response := apex_web_service.make_rest_request(
                            p_url         => l_api,
                            p_body        => '{'
                                      || '"post_url": "'
                                      || l_red_post_url
                                      || '", '
                                      || '"get_url": "'
                                      || l_red_get_url
                                      || '", '
                                      || '"pairs": '
                                      || r_l_pairs
                                      || ', '
                                      || '"bucket": "'
                                      || l_bucket
                                      || '"'
                                      || '}',
                            p_http_method => 'POST'
                        );
                        
                    --insert the response    
                        insert into gom_pdf_annotation_extracts (
                            attachment_id,
                            json_response,
                            key
                        ) values ( i.id,
                                   l_response,
                                   l_red_get_url );

                        r_l_pairs := null;
                    else
                        r_l_pairs := r_l_pairs || ',';
                    end if;

                end loop;

                r_l_pairs := '['
                             || trim(trailing ', ' from r_l_pairs)
                             || ']';
                apex_web_service.g_request_headers.delete();
                apex_web_service.g_request_headers(1).name := 'x-api-key';
                apex_web_service.g_request_headers(1).value := l_xapikey;
                l_response := apex_web_service.make_rest_request(
                    p_url         => l_api,
                    p_body        => '{'
                              || '"post_url": "'
                              || l_ann_post_url
                              || '", '
                              || '"get_url": "'
                              || l_ann_get_url
                              || '", '
                              || '"pairs": '
                              || r_l_pairs
                              || ', '
                              || '"bucket": "'
                              || l_bucket
                              || '"'
                              || '}',
                    p_http_method => 'POST'
                );

            --insert the response    
                insert into gom_pdf_annotation_extracts (
                    attachment_id,
                    json_response,
                    key
                ) values ( i.id,
                           l_response,
                           r_l_pairs );

                apex_web_service.g_request_headers.delete();
                apex_web_service.g_request_headers(1).name := 'x-api-key';
                apex_web_service.g_request_headers(1).value := l_xapikey;
            
            --send response
                l_response := apex_web_service.make_rest_request(
                    p_url         => l_api,
                    p_body        => '{'
                              || '"post_url": "'
                              || l_red_post_url
                              || '", '
                              || '"get_url": "'
                              || l_red_get_url
                              || '", '
                              || '"pairs": '
                              || r_l_pairs
                              || ', '
                              || '"bucket": "'
                              || l_bucket
                              || '"'
                              || '}',
                    p_http_method => 'POST'
                );
                
            --insert the response    
                insert into gom_pdf_annotation_extracts (
                    attachment_id,
                    json_response,
                    key
                ) values ( i.id,
                           l_response,
                           l_red_get_url );

            end if;
        end loop;

    exception
        when others then
            halo_db_logger.write_log('ICSR',
                                     'HALO',
                                     'GOM_ANNOTATIONS',
                                     'Error in procedure gom_insert_annotations',
                                     4,
                                     'Case ID: '
                                     || v_master_id
                                     || ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Error in procedure gom_insert_annotations'
                           || ' '
                           || sqlerrm
                           || chr(13)
                           || chr(10),
                p_pending_jobs => null
            );

    end gom_insert_annotations;

    procedure gom_get_annotations (
        p_instance_id number
    ) as

        l_api          varchar2(1000);
        l_bucket       varchar2(100);
        l_xapikey      varchar2(1000);
        l_presignedurl varchar2(4000);
        l_extension    varchar2(100);
        l_url          varchar2(4000);
        l_response     clob;
        v_master_id    number;
        v_revision     number;
    
    --only fetch annotated file
        cursor att_cur is
        select
            id,
            object_store_ref_key,
            description,
            filename
        from
            gom_attachment
        where
                master_id = v_master_id
            and revision = v_revision
            and object_store_ref_key like '%ANNOTATED%';

    begin
        l_api := gom_get_common_profile_value('Extract Annotations', 'URL_API');
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
        l_xapikey := gom_decrypt(gom_get_common_profile_value('Annotations Key', 'API_KEY'));
        halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_get_annotations', 1,
                                 'Case ID: ' || v_master_id);

        v_master_id := gom_get_instance_master_id(p_instance_id);
        v_revision := gom_current_prec_revision(v_master_id);
        for i in att_cur loop
        
        --remove "" from url
            select
                replace(
                    gom_s3_presigned_url(i.object_store_ref_key),
                    '"'
                )
            into l_url
            from
                dual;

            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'x-api-key';
            apex_web_service.g_request_headers(1).value := l_xapikey;
        
        --send response
            l_response := apex_web_service.make_rest_request(
                p_url         => l_api,
                p_body        => '{'
                          || '"presigned_url": "'
                          || l_url
                          || '", '
                          || '"bucket": "'
                          || l_bucket
                          || '"'
                          || '}',
                p_http_method => 'POST'
            );
        
        --insert response        
            insert into halo.gom_pdf_annotation_extracts (
                attachment_id,
                json_response
            ) values ( i.id,
                       l_response );

        end loop;

    exception
        when others then
            halo_db_logger.write_log('ICSR',
                                     'HALO',
                                     'GOM_ANNOTATIONS',
                                     'Error in procedure gom_get_annotations',
                                     4,
                                     'Case ID: '
                                     || v_master_id
                                     || ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());

            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Error in procedure gom_get_annotations '
                           || ' '
                           || sqlerrm
                           || chr(13)
                           || chr(10),
                p_pending_jobs => null
            );

    end gom_get_annotations;

    procedure gom_prepare_online_annotation (
        l_document_id in number,
        l_url         out varchar2
    ) as

        l_presignedurl         varchar2(4000);
        l_extension            varchar2(100);
        l_onlineurl            varchar2(4000);
        v_filename             varchar2(256 char);
        l_object_store_ref_key varchar2(255);
        l_master_id            number;
        l_output_filepathurl   varchar2(4000);
    begin
        l_onlineurl := gom_get_common_profile_value('Online attachment editor', 'URL');
        select
            object_store_ref_key,
            filename,
            master_id
        into
            l_object_store_ref_key,
            v_filename,
            l_master_id
        from
            gom_attachment
        where
            id = l_document_id;

        gom_write_log('INFO: GOM_COPY_S3_FILES_ANNOTATION_REDACTION:    MASTER_ID '
                      || l_master_id
                      || ' l_OBJECT_STORE_REF_KEY  '
                      || l_object_store_ref_key
                      || ' v_filename '
                      || v_filename
                      || ' l_master_id ' || l_master_id);

        l_presignedurl := apex_util.url_encode(gom_s3_presigned_url(l_object_store_ref_key, 1));
        l_output_filepathurl := gom_s3_presigned_url(l_object_store_ref_key, 1, 'POST');
        l_extension := substr(l_object_store_ref_key,
                              instr(l_object_store_ref_key, '.', -1) + 1,
                              length(l_object_store_ref_key) - instr(l_object_store_ref_key, '.', -1));

        l_output_filepathurl := apex_util.url_encode(l_output_filepathurl);
        l_url := l_onlineurl
                 || '/?isicsr=true&extension='
                 || l_extension
                 || '&documentid='
                 || l_document_id
                 || '&filepath='
                 || l_presignedurl
                 || '&output_filepath='
                 || l_output_filepathurl;

    end gom_prepare_online_annotation;

    procedure gom_create_file_for_annotation (
        p_instance_id number
    ) is

        l_filename_output            varchar2(4000);
        v_master_id                  number;
        v_revision                   number;
        l_extracted_annotation_count number;
    
    --fetch source file               
        cursor att_cur is
        select
            id,
            object_store_ref_key,
            description,
            filename,
            master_id
        from
            gom_attachment
        where
                master_id = v_master_id
            and revision = v_revision
            and filename not like 'DuplicateSearchResult_%' -- HLP-11976
            ;

    begin
        halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_create_file_for_annotation', 1,
                                 'Case ID: ' || v_master_id);

        v_master_id := gom_get_instance_master_id(p_instance_id);
        v_revision := gom_current_prec_revision(v_master_id);
        for i in att_cur loop
        
        --make sure there are no annotated/redacted file versions
            if
                i.description = 'application/pdf'
                and (
                    i.filename not like '%ANNOTATED%'
                    and i.filename not like '%REDACTED%'
                )
            then
                select
                    count(1)
                into l_extracted_annotation_count
                from
                    gom_pdf_annotations
                where
                        source = 'Metadata'
                    and attachment_id = i.id;

                if l_extracted_annotation_count = 0 then
                    gom_update_task_notes(
                        p_instance_id  => p_instance_id,
                        p_flag         => null,
                        p_notes        => 'Create file for Annotations/Redactions: No files created because no annotations were extracted from NLP in metadata'
                        ,
                        p_pending_jobs => null
                    );

                    halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_create_file_for_annotation', 1,
                                             'No annotations extracted from NLP in metadata');
                else
            
                --create files
                    halo.gom_copy_s3_files_annotation_redaction(
                        p_master_id    => i.master_id,
                        p_filename     => i.filename,
                        p_id           => i.id,
                        p_user         => v('APP_USER'),
                        p_out_filename => l_filename_output
                    );

                    halo_db_logger.write_log('ICSR', 'HALO', 'GOM_ANNOTATIONS', 'gom_create_file_for_annotation', 1,
                                             'l_filename_output: ' || l_filename_output);

                end if;

            end if;
        end loop;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_instance_id,
                p_flag         => 1,
                p_notes        => 'Create file for Annotations/Redactions: Error during processing',
                p_pending_jobs => null
            );

            halo_db_logger.write_log('ICSR',
                                     'HALO',
                                     'GOM_ANNOTATIONS',
                                     'gom_create_file_for_annotation',
                                     4,
                                     'Case ID: '
                                     || v_master_id
                                     || ' Exception: '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());

    end gom_create_file_for_annotation;

end gom_annotations;
/

