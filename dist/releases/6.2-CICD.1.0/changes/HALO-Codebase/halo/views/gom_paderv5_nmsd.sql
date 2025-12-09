-- liquibase formatted sql
-- changeset HALO:1764329017666 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_nmsd.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_nmsd.sql:null:f3b6960228bd6aece058f9559b1c7d0d634055e8:create

create or replace force editionable view halo.gom_paderv5_nmsd (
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
                gpb.icsr_c_1_1 c_1_1,
                gpb.icsr_id,
                nvl(gpb.p116_product,
                    chr(10))   dn,
                nvl(gpb.pt,
                    chr(10))   ae,
                nvl(gpb.initials,
                    chr(10))   initials,
                nvl(gpb.followups,
                    chr(10))   followups,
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
                )              src
            from
                gom_paderv5_base_view gpb
            where
                ( gpb.most_susp = 'No'
                  or gpb.most_susp is null )
                and gpb.is_mf = 'No'
                and gpb.icsr_has_selected_prod = 'Yes'
            order by
                gpb.icsr_c_1_1
        );

