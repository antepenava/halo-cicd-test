-- liquibase formatted sql
-- changeset HALO:1764246495300 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_literature_search_get_results.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_literature_search_get_results.sql:null:e42f6bab748a9eb5bca2a9f54137d307bc49afaf:create

create or replace procedure halo.gom_literature_search_get_results (
    p_instance_id number
) is  
/*------------------------------------------------  
-- Purpose:             Processes incoming literature search results. This should run as a scheduled batch job. 
-- Input/Output:        N/A 
-- Changes:            
                        1.1, 2025-02-18 (Amit Kumar) HLP-12475: Remove hardcoded values
   Owner                1.0, 2021-10-02 (PSP) 
------------------------------------------------*/

    v_master_id          number := gom_get_instance_master_id(p_instance_id);
    v_payload            clob;
    v_master_parent_id   number;
    v_author             varchar2(1000);
    v_title              varchar2(1000);
    v_doi                varchar2(1000);
    v_issn               varchar2(1000);
    v_language           varchar2(1000);
    v_publicationtype    varchar2(1000);
    v_publicationcountry varchar2(1000);
    v_url                varchar2(1000);
    v_pmid               varchar2(1000);
    v_articletitle       varchar2(1000);
    v_litmasterid        number;
    v_litorgentityid     number;
    v_processid          number;
    v_newinstance        number;
    v_smartsearch        varchar2(1);
    v_abstract           clob;
    v_datecompleted      varchar2(20);
    v_daterevised        varchar2(20);
    v_date               date;
    v_mastertypeid       number := gom_get_common_profile_value('Literature search', 'Default master type');
    vl_litworkflowid     number := gom_get_common_profile_value('Literature search', 'Literature review workflow');
    cursor searchresults is
    select
        id,
        created,
        updated,
        master_id,
        payload,
        status
    from
        gom_lit_search_results
    where  
     --MASTER_ID is null and -- Not yet processed 
            master_id = v_master_id
        and payload is not null -- Only process if there is a content 
        and status = 'NEW'
   -- and ENTITY_ID = sys_context('halo_ctx','HALO_ENTITY_ID')
        ;

begin
    if vl_litworkflowid is null then
        begin
            gom_write_log('INFO: GOM_LITERATURE_SEARCH_GET_RESULTS - DATA FETCHED FROM gom_lit_search_results ');
            select
                wf_coreprocess
            into v_processid
            from
                gom_wf
            where
                wf_id = vl_litworkflowid;

        exception
            when no_data_found then
                gom_write_log('ERROR: GOM_LITERATURE_SEARCH_GET_RESULTS - Unable to process. Please configure a valid workflow ID in Literature Search system configuration.'
                );
                return;
        end;

    else
        select
            wf_coreprocess
        into v_processid
        from
            gom_wf
        where
            wf_id = vl_litworkflowid;

        for rec in searchresults loop
            select
                rec.payload
            into v_payload
            from
                dual;
           -- Convert blob to clob 
          --v_payload := replace(v_payload, '\"', '"'); 
          --v_payload := trim(both '"' from v_payload); 
          -- Base details 
            begin
                select
                    jt.halo_id,
                    jt.title,
                    jt.smartsearch,
                    jt.articletitle,
                    jt.datecompleted,
                    jt.daterevised,
                    jt.doi,
                    jt.issn,
                    jt.article_language,
                    jt.publicationcountry,
                    jt.publicationtype,
                    jt.url,
                    jt.pmid
                into
                    v_master_parent_id,
                    v_title,
                    v_smartsearch,
                    v_articletitle,
                    v_datecompleted,
                    v_daterevised,
                    v_doi,
                    v_issn,
                    v_language,
                    v_publicationcountry,
                    v_publicationtype,
                    v_url,
                    v_pmid
                from
                    (
                        json_table ( v_payload format json, '$'
                            columns (
                                halo_id varchar2 ( 1000 ) path '$."halo_id"' default '' on error,
                                title varchar2 ( 2000 ) path '$."title"' default '' on error,
                                articletitle varchar2 ( 2000 ) path '$."articletitle"' default '' on error,
                                smartsearch varchar2 ( 1 ) path '$."smartSearch"' default 'N' on error,
                                datecompleted varchar2 ( 20 ) path '$."DateCompleted"' default 'N' on error,
                                daterevised varchar2 ( 20 ) path '$."DateRevised"' default 'N' on error,
                                doi varchar2 ( 1000 ) path '$."doi"' default '' on error,
                                issn varchar2 ( 1000 ) path '$."issn"' default '' on error,
                                article_language varchar2 ( 1000 ) path '$."language"' default '' on error,
                                publicationcountry varchar2 ( 1000 ) path '$."publicationCountry"' default '' on error,
                                publicationtype varchar2 ( 1000 ) path '$."publicationType"' default '' on error,
                                url varchar2 ( 1000 ) path '$."url"' default '' on error,
                                pmid varchar2 ( 1000 ) path '$."PMID"' default '' on error
                            )
                        )
                    as jt );

            exception
                when others then
                    gom_write_log('ERROR: GOM_LITERATURE_SEARCH_GET_RESULTS - The literature response could not be read. Please check that the literature search is configured. ' || sqlerrm
                    );
                    continue;
            end;
          -- Author details 
            select
                listagg(jt.lastname
                        || ', '
                        || jt.forename, '; ')
            into v_author
            from
                (
                    json_table ( v_payload format json, '$.Author[*]'
                        columns (
                            lastname varchar2 ( 100 ) path '$.LastName',
                            forename varchar2 ( 100 ) path '$.ForeName'
                        )
                    )
                as jt ); 

          -- Abstract 
            select
                listagg(jt.abstract)
            into v_abstract
            from
                (
                    json_table ( v_payload format json, '$.abstract[*]'
                        columns (
                            abstract clob path '$.Text'
                        )
                    )
                as jt ); 

          -- Calculate publication date 
            begin
                if v_daterevised is not null then
                    v_date := to_date ( v_daterevised, 'DD-MM-YYYY' );
                elsif v_datecompleted is not null then
                    v_date := to_date ( v_datecompleted, 'DD-MM-YYYY' );
                end if; 

              -- No valid date found 
            exception
                when others then
                    v_date := null;
            end; 

          -- Create literature search record 

          -- Get organization from the master record (Lit. monitoring record) 
            begin
                select
                    master_orgentity_id
                into v_litorgentityid
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = v_master_parent_id;

            exception
                when others then
                    null;
            end; 

            -- Create record 
            gom_newprocessrecord(
                p_master_orgentity_id => v_litorgentityid,
                p_master_title        => substr(v_title, 1, 255),
                p_master_description  => substr(v_payload, 1, 4000),
                p_master_wf_id        => vl_litworkflowid,
                p_master_type         => v_mastertypeid,
                p_master_coreprocess  => v_processid,
                p_master_parent_id    => v_master_parent_id,
                p_master_user_id      => null,
                p_master_id           => v_litmasterid
            );  
            -- below block is commentd coz till now comprehend appended entities
            -- begin
            --     gom_write_log('INFO: GOM_PROCESS_MASTER_X_KEYWORDS - start inserting data for master_id ' || v_master_id ||' > ' || v_LitMasterID) ;
            --     insert into  
            --     GOM_PROCESS_MASTER_X_KEYWORDS 
            --     (MASTER_ID, KEYWORD, CONTEXT, CONFIDENCE, CREATE_TIME, MODIFIED_TIME) 
            --             -- Add Keywords from Comprehend 
            --     select distinct v_LitMasterID, jt.vText, jt.Category, max(jt.Score), current_timestamp, current_timestamp 
            --             from ( 
            --                 json_table(v_payload FORMAT JSON, '$.analysis.Entities[*]' 
            --                         columns ( 
            --                             vText VARCHAR2(100) PATH '$.Text', 
            --                             Category VARCHAR2(100) PATH '$.Category', 
            --                             Score NUMBER PATH '$.Score' 
            --                         ) 
            --                        ) as jt 
            --                 ) group by v_LitMasterID, jt.vText, jt.Category 
            --      union 
            --             -- Add Keywords from Article 
            --             select v_LitMasterID, jt.NameOfSubstance, 'NameOfSubstance',  1, current_timestamp, current_timestamp 
            --             from ( 
            --                 json_table(v_payload FORMAT JSON, '$.ChemicalList[*]' 
            --                         columns ( 
            --                             NameOfSubstance VARCHAR2(100) PATH '$.NameOfSubstance' 
            --                         ) 
            --                        ) as jt 
            --                 );
            --     gom_write_log('INFO: GOM_PROCESS_MASTER_X_KEYWORDS - keyword inserting data for master_id ' || v_LitMasterID);
            -- exception when others then 
            --     gom_write_log('ERROR: Data not Inserted in GOM_PROCESS_MASTER_X_KEYWORDS for master id ' || v_master_id || ' > '|| v_LitMasterID || sqlerrm );  
            -- end;

            gom_create_child_record(
                p_child_id         => v_litmasterid,
                p_child_date_1     => v_date,
                p_child_char255_1  => substr(v_articletitle, 1, 255),
                p_child_char255_2  => substr(v_author, 1, 255),
                p_child_char255_3  => substr(v_title, 1, 255),
                p_child_char255_5  => substr(v_publicationtype, 1, 255),
                p_child_char255_6  => substr(v_doi, 1, 255),
                p_child_char255_7  => substr(v_issn, 1, 255),
                p_child_char255_10 => substr(v_pmid, 1, 255),
                p_child_char255_15 => substr(v_url, 1, 255),
                p_child_char255_16 => substr(
                    upper(v_language),
                    1,
                    255
                ),
               -- P_CHILD_CHAR4000_1 => substr(v_abstract, 1, 4000),
                p_child_clob_1     => to_char(v_abstract),
                p_page_id          => 109
            );  
            -- Start workflow   
            sdb_wf_new_task_instance(
                gom_get_first_wf_task_id(vl_litworkflowid),
                vl_litworkflowid,
                v_litmasterid,
                1,
                null,
                'Automatic literature search result',
                v_newinstance
            );      
          -- Mark record as processed 
          --update GOM_LIT_SEARCH_RESULTS set master_id = v_LitMasterID, UPDATED = current_timestamp where ID = rec.ID; 
            update gom_lit_search_results
            set
                status = 'SUCCESS',
                updated = current_timestamp
            where
                    master_id = v_master_parent_id
                and id = rec.id;

            commit;
        end loop;

    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_LITERATURE_SEARCH_GET_RESULTS - Failed to get literature results. Please check if literature APIs are configured - or turn of the backend job / scheduler, to disable the Literature module. ' || sqlerrm
        );
end;
/

