-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992353 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance.sql:null:4bb167d0e4e130fa4eb6c0be2eac35d179a511e3:create

create or replace force editionable view interface_datamart.vw_mpd_substance (
    mpd_substance_id,
    product_type_id,
    term_type_id,
    name_variation_type_id,
    owner_org_id,
    mpd_st_source_id,
    mpd_pi_id,
    mpd_sp_id,
    halo_code,
    substance_preferred_name,
    base_substance_preferred_name,
    base_mpd_substance_id,
    cas_number,
    molecular_formula,
    classification,
    cbd,
    created_date,
    created_by,
    replaced_date,
    replaced_by,
    nullified_date,
    nullified_by,
    deprecated_flag,
    suppress_coding_flag,
    sender_local_code,
    comment_substance,
    last_modified_date,
    source_rowid
) as
    select /*+ PUSH_PRED(SV) */
        src.mpd_substance_id,
        src.product_type_id,
        src.term_type_id,
        src.name_variation_type_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.mpd_pi_id,
        src.mpd_sp_id,
        src.halo_code,
        src.substance_preferred_name,
        case src.name_variation_type_id
            when 7 then
                    case sv.c
                        when 1 then
                            sv.substance_preferred_name
                        when 0 then
                            src.substance_preferred_name
                        else
                            null
                    end
            else
                src.substance_preferred_name
        end       as base_substance_preferred_name,
        case src.name_variation_type_id
            when 7 then
                    case sv.c
                        when 1 then
                            sv.base_mpd_substance_id
                        when 0 then
                            src.mpd_substance_id
                        else
                            null
                    end
            else
                src.mpd_substance_id
        end       as base_mpd_substance_id,
        src.cas_number,
        src.molecular_formula,
        src.classification,
        src.cbd,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.replaced_by,
        src.nullified_date,
        src.nullified_by,
        src.deprecated_flag,
        src.suppress_coding_flag,
        src.sender_local_code,
        src.comment_substance,
        src.last_modified_date,
        src.rowid mpd_substance_rowid
    from
        halodb.vw_mpd_substance src
        left join (
            select
                sgs.mpd_substance_id,
                max(sb.mpd_substance_id)         base_mpd_substance_id,
                max(sb.substance_preferred_name) substance_preferred_name,
                count(1)                         c
            from
                     halodb.vw_mpd_substance_group_substance sgs
                join halodb.vw_mpd_substance_group_substance sgs2 on sgs.mpd_substance_group_id = sgs2.mpd_substance_group_id
                join halodb.vw_mpd_substance                 sb on sgs2.mpd_substance_id = sb.mpd_substance_id
                                                   and sb.name_variation_type_id = 6
            where
                sb.replaced_date is null
                and sb.nullified_date is null
            group by
                sgs.mpd_substance_id
        )                       sv on ( ( src.mpd_substance_id = sv.mpd_substance_id )
                  and ( src.name_variation_type_id = 7 ) );

