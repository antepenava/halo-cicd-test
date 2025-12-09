-- liquibase formatted sql
-- changeset HALO:1764329018664 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_sumcnt.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_sumcnt.sql:null:848115fe3358d5d4d18c06b98b4537eda44185b1:create

create or replace force editionable view halo.gom_paderv5_sumcnt (
    json
) as
    select
            json_object(
                'FIFI' value to_char(fifi),
                        'SLI' value to_char(sli),
                        'NSLI' value to_char(nsli),
                        'NSUI' value to_char(nsui),
                        'FIFF' value to_char(fiff),
                        'SLF' value to_char(slf),
                        'NSLF' value to_char(nslf),
                        'NSUF' value to_char(nsuf),
                        'FIFT' value to_char(fift),
                        'SLT' value to_char(slt),
                        'NSLT' value to_char(nslt),
                        'NSUT' value to_char(nsut)
            )
        json
    from
        (
            select
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') <> 'Listed'
                             and gpb.initials is not null then
                            gpb.icsr_id
                    end
                ) fifi,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') <> 'Listed'
                             and gpb.initials is null then
                            gpb.icsr_id
                    end
                ) fiff,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') <> 'Listed' then
                            gpb.icsr_id
                    end
                ) fift,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') = 'Listed'
                             and gpb.initials is not null then
                            gpb.icsr_id
                    end
                ) sli,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') = 'Listed'
                             and gpb.initials is null then
                            gpb.icsr_id
                    end
                ) slf,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and nvl(p116_listedness, 'NO') = 'Listed' then
                            gpb.icsr_id
                    end
                ) slt,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') = 'Listed'
                             and gpb.initials is not null then
                            gpb.icsr_id
                    end
                ) nsli,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') = 'Listed'
                             and gpb.initials is null then
                            gpb.icsr_id
                    end
                ) nslf,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') = 'Listed' then
                            gpb.icsr_id
                    end
                ) nslt,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') <> 'Listed'
                             and gpb.initials is not null then
                            gpb.icsr_id
                    end
                ) nsui,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') <> 'Listed'
                             and gpb.initials is null then
                            gpb.icsr_id
                    end
                ) nsuf,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and nvl(p116_listedness, 'NO') <> 'Listed' then
                            gpb.icsr_id
                    end
                ) nsut
            from
                gom_paderv5_base_view gpb
            where
                    gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
        );

