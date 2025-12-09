-- liquibase formatted sql
-- changeset HALO:1764329018496 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_sli.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_sli.sql:null:a49b0bb3a944bba884262383921b33e9f91cfbfa:create

create or replace force editionable view halo.gom_paderv5_sli (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,   
--'INITIAL' value "INITIALS",   
--'FU' value "FOLLOWUPS",   
                'INITIALFU' value initialfu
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
                    chr(10)) followups,
                nvl(gpb.initials,
                    chr(10))
                || decode(gpb.followups, null, '', ' ('
                                                   || gpb.followups
                                                   || ')')      initialfu
            from
                halo.gom_paderv5_base_view gpb
            where
                    gpb.serious_icsr = 'Yes'
                and nvl(p116_listedness, 'NO') = 'Listed'
                and gpb.initials is not null
                and gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
            order by
                gpb.icsr_c_1_1
        );

