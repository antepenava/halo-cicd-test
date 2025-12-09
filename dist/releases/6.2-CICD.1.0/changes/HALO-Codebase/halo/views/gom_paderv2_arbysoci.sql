-- liquibase formatted sql
-- changeset HALO:1764329014712 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv2_arbysoci.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv2_arbysoci.sql:null:b55bf6f4e52180f4c4900bf30a17f79ab769522e:create

create or replace force editionable view halo.gom_paderv2_arbysoci (
    json
) as
    select
            json_object(
                'SOC' value soc,
                        'PT' value pt,
                        'SD' value sd,
                        'SF' value sf,
                        'NSD' value nsd,
                        'NSF' value nsf,
                        'TOT' value tot,
                        'RN' value decode(rn, 1, 1, null)
            )
        json
    from
        (
            select
                decode(
                    grouping(gpb.soc),
                    0,
                    to_char(gpb.soc),
                    'GRAND TOTAL'
                )                           soc,
                decode(
                    grouping(gpb.pt),
                    0,
                    to_char(gpb.pt),
                    decode(
                        grouping(gpb.soc),
                        0,
                        'SUBTOTAL',
                        chr(10)
                    )
                )                           pt,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and gpb.dom_foreign = 'Domestic' then
                            gpb.icsr_id
                    end
                )                           sd,
                count(distinct
                    case
                        when gpb.serious_icsr = 'Yes'
                             and gpb.dom_foreign = 'Foreign' then
                            gpb.icsr_id
                    end
                )                           sf,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and gpb.dom_foreign = 'Domestic' then
                            gpb.icsr_id
                    end
                )                           nsd,
                count(distinct
                    case
                        when gpb.serious_icsr = 'No'
                             and gpb.dom_foreign = 'Foreign' then
                            gpb.icsr_id
                    end
                )                           nsf,
                count(distinct gpb.icsr_id) tot,
                row_number()
                over(partition by gpb.soc
                     order by
                         gpb.soc
                )                           rn
            from
                gom_pader_base_view gpb
            where
                    gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
                and gpb.initials is not null
            group by
                rollup(gpb.soc,
                       gpb.pt)
        );

