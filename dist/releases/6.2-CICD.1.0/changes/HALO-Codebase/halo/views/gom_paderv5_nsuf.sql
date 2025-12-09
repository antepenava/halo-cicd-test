-- liquibase formatted sql
-- changeset HALO:1764329018126 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_nsuf.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_nsuf.sql:null:e3515582b955d7e115dff2ef0447f7431daaf3e7:create

create or replace force editionable view halo.gom_paderv5_nsuf (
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
                    gpb.serious_icsr = 'No'
                and nvl(p116_listedness, 'NO') <> 'Listed'
                and gpb.initials is null
                and gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
            order by
                gpb.icsr_c_1_1
        );

