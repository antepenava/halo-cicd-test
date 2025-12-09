-- liquibase formatted sql
-- changeset HALO:1764329010098 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_cumulative.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_cumulative.sql:null:fbccbf3227267a5c95954d2abff7bd0227859557:create

create or replace force editionable view halo.gom_dsur_cumulative (
    json
) as
    select
            json_object(
                'SOC' value soc,
                        'PT' value pt,
                        'IMP' value imp,
                        'PLACEBO' value placebo,
                        'COMPARATOR' value comparator,
                        'BLINDED' value blinded,
                        'RN' value decode(rn, 1, 1, null)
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
                sum(blinded)    as blinded
            from
                gom_dsur_cumulative_main
            group by
                rollup(soc,
                       pt)
        );

