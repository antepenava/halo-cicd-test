-- liquibase formatted sql
-- changeset HALO:1764246527075 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_sync_llts_from_meddra_collection.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_sync_llts_from_meddra_collection.sql:null:0ceb0c7700f39d31f30c7791b7e5f70b6652a834:create

create or replace procedure halo.gom_sync_llts_from_meddra_collection (
    p_master_id      in number,
    p_meddra_version in varchar2 default gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
    p_language_code  in varchar2 default 'EN'
) is 
/******************************************************************************
   NAME:           GOM_SYNC_LLTS_FROM_MEDDRA_COLLECTION
   PURPOSE:        "Flattens" MedDRA collections in the LLTs
   Input/Output:   p_master_id: ID of the collection. The procedure do not accept update of non-current revisions.
                   p_meddra_version - Optional meddra version. Defaults to latest
                   p_language_code - Optional meddra language. Defaults to "EN" 
   AUTHOR:         PSP
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023-12-28  PSP       JIRA NVS-399 Created

-- LEGACY -- See package GOM_SYNC_MEDDRA_SMQS_AND_FLAT

******************************************************************************/
    l_master_id number := p_master_id;
    l_revision  number := gom_current_prec_revision(p_master_id);
begin
    delete from meddra_x_collection
    where
            collection_id = l_master_id
        and collection_revision = l_revision;

    insert into meddra_x_collection (
        collection_id,
        collection_revision,
        meddra_soc_code,
        meddra_soc_name,
        meddra_hlgt_code,
        meddra_hlgt_name,
        meddra_hlt_code,
        meddra_hlt_name,
        meddra_pt_code,
        meddra_pt_name,
        meddra_llt_code,
        meddra_llt_name,
        selection_type,
        last_modified_date
    )
        select
            l_master_id,
            l_revision,
            f.soc_code,
            f.soc_name,
            f.hlgt_code,
            f.hlgt_name,
            f.hlt_code,
            f.hlt_name,
            f.pt_code,
            f.pt_name,
            f.llt_code,
            f.llt_name,
            x.selection_type,
            current_timestamp
        from
                 meddra_full f
            join term_level_x_collection x on ( x.code = f.llt_code
                                                and x.term_level = 'LLT' )
                                              or ( x.code = f.pt_code
                                                   and x.term_level = 'PT' )
                                              or ( x.code = f.hlt_code
                                                   and x.term_level = 'HLT' )
                                              or ( x.code = f.hlgt_code
                                                   and x.term_level = 'HLGT' )
                                              or ( x.code = f.soc_code
                                                   and x.term_level = 'SOC' )
        where
                x.collection_id = l_master_id
            and x.collection_revision = l_revision
            and f.meddra_version = p_meddra_version
            and f.language_code = p_language_code;
        -- Collections (to be updated to iterate through underlying collections in collections... PSP 5.dec.2023)
    insert into meddra_x_collection (
        collection_id,
        collection_revision,
        meddra_soc_code,
        meddra_soc_name,
        meddra_hlgt_code,
        meddra_hlgt_name,
        meddra_hlt_code,
        meddra_hlt_name,
        meddra_pt_code,
        meddra_pt_name,
        meddra_llt_code,
        meddra_llt_name,
        selection_type
    )
        select
            l_master_id,
            l_revision,
            f.meddra_soc_code,
            f.meddra_soc_name,
            f.meddra_hlgt_code,
            f.meddra_hlgt_name,
            f.meddra_hlt_code,
            f.meddra_hlt_name,
            f.meddra_pt_code,
            f.meddra_pt_name,
            f.meddra_llt_code,
            f.meddra_llt_name, 
        -- Special logic when using collections in collections..
            case
                when x.selection_type = 'E' then /* If the collection is included as "Exclusion" then negate the collection type */
                    decode(f.selection_type, 'E', 'I', 'I', 'E',
                           f.selection_type)
                else
                    f.selection_type
            end
        from
                 meddra_x_collection f
            join term_level_x_collection x on ( x.code = f.collection_id
                                                and f.collection_revision = gom_current_prec_revision(f.collection_id)
                                                and x.term_level like '%MQ%' )
        where
                x.collection_id = l_master_id
            and x.collection_revision = l_revision;

    commit;
exception
    when others then
        -- All errors are surfaced.. 
        raise;
end;
/

