-- liquibase formatted sql
-- changeset HALO:1764329018313 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_sl.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_sl.sql:null:af4fc3509281f3c808d5224a0f34bc7430e0e231:create

create or replace force editionable view halo.gom_paderv5_sl (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,
                'INITIAL' value initials,
                'FU' value followups,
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
                gom_paderv5_base_view gpb
            where
                    gpb.serious_icsr = 'Yes'
                and nvl(p116_listedness, 'NO') = 'Listed'
                and gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
            order by
                gpb.icsr_c_1_1
        );

