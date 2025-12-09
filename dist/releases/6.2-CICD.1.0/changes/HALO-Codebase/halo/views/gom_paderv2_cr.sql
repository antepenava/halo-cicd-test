-- liquibase formatted sql
-- changeset HALO:1764329014783 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv2_cr.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv2_cr.sql:null:895009956e039b39d3325c7557fb0c64ccceee30:create

create or replace force editionable view halo.gom_paderv2_cr (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,
                'INITIAL' value initials,
                'FU' value followups
            )
        json
    from
        (
            select distinct
                gpb.icsr_c_1_1,
                gpb.icsr_id,
                gpb.pt,
                nvl(gpb.initials,
                    chr(10)) initials,
                nvl(gpb.followups,
                    chr(10)) followups
            from
                gom_pader_base_view gpb
            where
                    gpb.serious_icsr = 'Yes'
                and nvl(p116_listedness, 'NO') <> 'Listed'
                and gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
        );

