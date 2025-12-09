-- liquibase formatted sql
-- changeset HALO:1764324111045 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_prr.sql
-- sqlcl_snapshot src/database/halo/functions/get_prr.sql:null:3ba29d95e1d13dce8681dacda349887f1baf0a35:create

create or replace function halo.get_prr (
    insoccode in number,
    inptcode  in number,
    productid in number
) return number is

    check_result number := 0;
    a            number := 0;
    b            number := 0;
    c            number := 0;
    d            number := 0;
    ratio1       number := 0;
    ratio2       number := 0;
begin
    if
        insoccode is not null
        and inptcode is not null
        and productid is not null
    then 
    --A calculation

        select
            count(distinct rel.master_id)
        into a
        from
                 halo.gom_e2br3_g_k_9_i rel
            join halo.gom_e2br3_e           events on events.master_id = rel.master_id
                                            and events.revision = rel.revision
                                            and events.id = rel.event_id
            join halo.gom_e2br3_g_k         drugs on drugs.master_id = rel.master_id
                                             and drugs.revision = rel.revision
                                             and drugs.id = rel.product_id
            join halo.gom_e2br3_c           c on c.master_id = rel.master_id
                                       and c.revision = rel.revision
            join halo.gom_e2br3_c_2_r       rep on rep.master_id = rel.master_id
                                             and rep.revision = rel.revision
            join halo.meddra_soc_term soc
            join halo.meddra_pref_term      pt on soc.soc_code = pt.pt_soc_code
            join halo.meddra_low_level_term llt on llt.pt_code = pt.pt_code on llt.llt_code = events.e_i_2_1b
        where
                soc.soc_code = insoccode
            and pt.pt_code = inptcode
            and drugs.id = productid
            and c.revision = halo.gom_current_prec_revision(c.master_id);
 --B calculation
        select
            count(distinct rel.master_id)
        into b
        from
                 halo.gom_e2br3_g_k_9_i rel
            join halo.gom_e2br3_e           events on events.master_id = rel.master_id
                                            and events.revision = rel.revision
                                            and events.id = rel.event_id
            join halo.gom_e2br3_g_k         drugs on drugs.master_id = rel.master_id
                                             and halo.drugs.revision = rel.revision
                                             and halo.drugs.id = rel.product_id
            join halo.gom_e2br3_c           c on c.master_id = rel.master_id
                                       and c.revision = rel.revision
            join halo.gom_e2br3_c_2_r       rep on rep.master_id = rel.master_id
                                             and rep.revision = rel.revision
            join halo.meddra_soc_term soc
            join halo.meddra_pref_term      pt on soc.soc_code = pt.pt_soc_code
            join halo.meddra_low_level_term llt on llt.pt_code = pt.pt_code on llt.llt_code = events.e_i_2_1b
        where
                soc.soc_code <> insoccode
            and pt.pt_code <> inptcode
            and drugs.id = productid
            and c.revision = halo.gom_current_prec_revision(c.master_id);
 
  --C calculation
        select
            count(distinct rel.master_id)
        into c
        from
                 halo.gom_e2br3_g_k_9_i rel
            join halo.gom_e2br3_e           events on events.master_id = rel.master_id
                                            and events.revision = rel.revision
                                            and events.id = rel.event_id
            join halo.gom_e2br3_g_k         drugs on drugs.master_id = rel.master_id
                                             and drugs.revision = rel.revision
                                             and drugs.id = rel.product_id
            join halo.gom_e2br3_c           c on c.master_id = rel.master_id
                                       and c.revision = rel.revision
            join halo.gom_e2br3_c_2_r       rep on rep.master_id = rel.master_id
                                             and rep.revision = rel.revision
            join halo.meddra_soc_term soc
            join halo.meddra_pref_term      pt on soc.soc_code = pt.pt_soc_code
            join halo.meddra_low_level_term llt on llt.pt_code = pt.pt_code on llt.llt_code = events.e_i_2_1b
        where
                soc.soc_code = insoccode
            and pt.pt_code = inptcode
            and drugs.id <> productid
            and c.revision = halo.gom_current_prec_revision(c.master_id);
 
  --D calculation
        select
            count(distinct rel.master_id)
        into d
        from
                 halo.gom_e2br3_g_k_9_i rel
            join halo.gom_e2br3_e           events on events.master_id = rel.master_id
                                            and events.revision = rel.revision
                                            and events.id = rel.event_id
            join halo.gom_e2br3_g_k         drugs on drugs.master_id = rel.master_id
                                             and drugs.revision = rel.revision
                                             and drugs.id = rel.product_id
            join halo.gom_e2br3_c           c on c.master_id = rel.master_id
                                       and c.revision = rel.revision
            join halo.gom_e2br3_c_2_r       rep on rep.master_id = rel.master_id
                                             and rep.revision = rel.revision
            join halo.meddra_soc_term soc
            join halo.meddra_pref_term      pt on soc.soc_code = pt.pt_soc_code
            join halo.meddra_low_level_term llt on llt.pt_code = pt.pt_code on llt.llt_code = events.e_i_2_1b
        where
                soc.soc_code <> insoccode
            and pt.pt_code <> inptcode
            and drugs.id <> productid
            and c.revision = halo.gom_current_prec_revision(c.master_id);

        b := a + b;
        d := c + d;
        if (
            b <> 0
            and d <> 0
        ) then
            ratio1 := a / b;
            ratio2 := c / d;
        end if;

        if ratio2 <> 0 then
            check_result := ratio1 / ratio2;
            check_result := to_char(check_result, 'fm9999999.90');
        end if;

    else
        check_result := 0;
    end if;

    return check_result;
end;
/

