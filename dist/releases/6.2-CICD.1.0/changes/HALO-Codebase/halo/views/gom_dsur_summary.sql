-- liquibase formatted sql
-- changeset HALO:1764329012040 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_summary.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_summary.sql:null:7ce2e705bc312266aa7deafd28a180743c2df4df:create

create or replace force editionable view halo.gom_dsur_summary (
    json
) as
    select
            json_object(
                'SOC' value soc,
                        'PT' value pt,
                        'SUSAR' value susar,
                        'IMP' value imp,
                        'PLACEBO' value placebo,
                        'COMPARATOR' value comparator,
                        'BLINDED' value blinded,
                        'RN' value decode(rn, 1, 1, null),
                        'SUSAR' value decode(susar,
                                             1,
                                             'SUSAR',
                                             chr(10))
            )
        json
    from
        (
            select
                decode(
                    grouping(soc),
                    0,
                    to_char(soc),
                    'GRAND TOTAL'
                )               soc,
                decode(
                    grouping(pt),
                    0,
                    to_char(pt),
                    decode(
                        grouping(soc),
                        0,
                        'SUBTOTAL',
                        chr(10)
                    )
                )               pt,
                row_number()
                over(partition by soc
                     order by
                         soc
                )               rn,
                sum(imp)        as imp,
                sum(placebo)    as placebo,
                sum(comparator) as comparator,
                sum(blinded)    as blinded,
                sum(susar)      as susar
            from
                gom_dsur_summary_main
            group by
                rollup(soc,
                       pt)
        );

