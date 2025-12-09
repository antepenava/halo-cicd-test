-- liquibase formatted sql
-- changeset HALO:1764329013733 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv2_30.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv2_30.sql:null:213cc15ebf2482776ff4f985973d5ff5eb62c3da:create

create or replace force editionable view halo.gom_paderv2_30 (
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
                gom_pader_base_view gpb
            where
                ( nvl(p116_exp_criteria, 'NO') = '30-days'
                  or gpb.is_mf = 'No'
                  and p116_device_problem_code is not null )
                and gpb.most_susp = 'Yes'
        );

