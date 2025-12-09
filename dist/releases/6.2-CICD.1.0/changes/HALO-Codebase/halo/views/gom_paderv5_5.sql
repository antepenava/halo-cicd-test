-- liquibase formatted sql
-- changeset HALO:1764329015955 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_5.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_5.sql:null:fc9d3186b7aaf633102f01c35033361edbbcd337:create

create or replace force editionable view halo.gom_paderv5_5 (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,
                'INITIAL' value initials,
                'FU' value followups,
                'PROBLEM' value devcode
            )
        json
    from
        (
            select distinct
                nvl(gpb.icsr_c_1_1,
                    chr(10)) icsr_c_1_1,
                gpb.icsr_id,
                nvl(gpb.devcode,
                    chr(10)) devcode,
                nvl(gpb.pt,
                    chr(10)) pt,
                nvl(gpb.initials,
                    chr(10)) initials,
                nvl(gpb.followups,
                    chr(10)) followups
            from
                gom_paderv5_base_view gpb
            where
                    nvl(p116_exp_criteria, 'NO') = '5-days'
                and gpb.most_susp = 'Yes'
            order by
                nvl(gpb.icsr_c_1_1,
                    chr(10))
        );

