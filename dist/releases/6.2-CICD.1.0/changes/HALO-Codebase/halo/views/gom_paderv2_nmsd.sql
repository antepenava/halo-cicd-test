-- liquibase formatted sql
-- changeset HALO:1764329014898 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv2_nmsd.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv2_nmsd.sql:null:66de8a4e5e50ed02f2b71b773dfdb756d8f13d56:create

create or replace force editionable view halo.gom_paderv2_nmsd (
    json
) as
    select
            json_object(
                'CASENUMBER' value c_1_1,
                'DN' value dn,
                'AE' value ae,
                'INITIAL' value initials,
                'FU' value followups,
                        'SRC' value src
            )
        json
    from
        (
            select distinct
                gpb.icsr_c_1_1   c_1_1,
                gpb.icsr_id,
                gpb.p116_product dn,
                gpb.pt           ae,
                nvl(gpb.initials,
                    chr(10))     initials,
                nvl(gpb.followups,
                    chr(10))     followups,
                (
                    select
                        nvl(clv.lv_charval1, mlv.lv_charval1)
                    from
                        gom_process_master m,
                        gom_lv             mlv,
                        gom_e2br3_c        c,
                        gom_lv             clv
                    where
                            m.master_id = gpb.icsr_id
                        and m.revision = gom_current_prec_revision(gpb.icsr_id)
                        and m.master_type = mlv.lv_numval1 (+)
                        and mlv.lv_refid (+) = 10
                        and c.master_id (+) = m.master_id
                        and c.revision (+) = m.revision
                        and clv.lv_refid (+) = 500
                        and clv.lv_numval1 (+) = c.c_1_3
                )                src
            from
                gom_pader_base_view gpb
            where
                    gpb.most_susp = 'No'
                and gpb.is_mf = 'No'
                and gpb.icsr_has_selected_prod = 'Yes'
        );

