-- liquibase formatted sql
-- changeset HALO:1764246457992 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_auto_calc_drug_days.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_auto_calc_drug_days.sql:null:c02a12d4917793820832f7b855f0e5039b32037e:create

create or replace procedure halo.gom_auto_calc_drug_days (
    p_master_id in number
) is

--PURPOSE:               AUTOCALCULATES  G_K_4_R_6a,E_I_6A,G_K_9_I_3_1A,G_K_9_I_3_2A FIELDS
--                       BASED ON G_K_4_R_4, G_K_4_R_5, E_I_4, E_I_5 IN ICSR REPORTS
--INPUT/OUTPUT:          p_master_id: date calculation   
--AUTHOR:                DORIAN HABEK
-- CHANGES:              1.0 2024-02-12, Created (DH) HLP-8008

--dosage type
    type r_dosage is record (
            d_date number,
            d_id   number
    );
    type t_dosage is
        table of r_dosage;
    v_dosage  t_dosage;

--event type    
    type r_event is record (
            e_date number,
            e_id   number
    );
    type t_event is
        table of r_event;
    v_event   t_event;

--latency type    
    type r_latency is record (
            l_id     number,
            l_date_1 number,
            l_date_2 number
    );
    type t_latency is
        table of r_latency;
    v_latency t_latency;

--DOSAGE CURSOR

    cursor cur_dosage is
    select
        replace((to_date(sub.g_k_4_r_4, 'yyyy-mm-dd') - to_date(sub.g_k_4_r_5, 'yyyy-mm-dd')), '-', ''),
        sub.id
    from
        gom_e2br3_g_k_4_r sub
    where
        sub.g_k_4_r_6a is null
        and sub.g_k_4_r_6b is null
        and sub.g_k_4_r_4 != 'NASK'
        and sub.g_k_4_r_5 != 'NASK'
        and sub.g_k_4_r_4 is not null
        and sub.g_k_4_r_5 is not null
        and regexp_like ( sub.g_k_4_r_4,
                          '^[0-9]+$' )
        and regexp_like ( sub.g_k_4_r_5,
                          '^[0-9]+$' )
        and sub.revision = gom_current_prec_revision(p_master_id)
        and sub.master_id = p_master_id;

--EVENT CURSOR        
    cursor cur_event is
    select
        replace(((to_date(sub.e_i_4, 'yyyy-mm-dd')) - to_date(sub.e_i_5, 'yyyy-mm-dd')), '-', ''),
        sub.id
    from
        gom_e2br3_e sub
    where
        sub.e_i_6a is null
        and sub.e_i_6b is null
        and sub.e_i_4 is not null
        and sub.e_i_5 is not null
        and regexp_like ( sub.e_i_4,
                          '^[0-9]+$' )
        and regexp_like ( sub.e_i_5,
                          '^[0-9]+$' )
        and sub.revision = gom_current_prec_revision(p_master_id)
        and sub.master_id = p_master_id;

--LATENCY CURSOR        
    cursor cur_latency is
    select
        sub.id,
        replace((to_date(sub2.g_k_4_r_4, 'yyyy-mm-dd') - to_date(sub1.e_i_4, 'yyyy-mm-dd')), '-', ''),
        replace((to_date(sub2.g_k_4_r_5, 'yyyy-mm-dd') - to_date(sub1.e_i_4, 'yyyy-mm-dd')), '-', '')
    from
             gom_e2br3_g_k_9_i sub
        join gom_e2br3_e       sub1 on ( sub1.master_id = sub.master_id
                                   and sub1.revision = sub.revision
                                   and sub1.id = sub.event_id )
        join gom_e2br3_g_k_4_r sub2 on ( sub2.master_id = sub1.master_id
                                         and sub2.revision = sub.revision
                                         and sub2.product_id = sub.product_id )
    where
        sub2.g_k_4_r_4 is not null
        and sub1.e_i_4 is not null
        and sub2.g_k_4_r_5 is not null
        and sub1.e_i_5 is not null
        and g_k_9_i_3_1a is null
        and g_k_9_i_3_2a is null
        and regexp_like ( sub2.g_k_4_r_4,
                          '^[0-9]+$' )
        and regexp_like ( sub2.g_k_4_r_5,
                          '^[0-9]+$' )
        and regexp_like ( sub1.e_i_4,
                          '^[0-9]+$' )
        and sub.revision = gom_current_prec_revision(p_master_id)
        and sub.master_id = p_master_id;

begin
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AUTO_CALC_DRUG_DAYS', 2,
                             'BEGIN - GOM_AUTO_CALC_DRUG_DAYS - Opening cursor and fetching data :  ' || p_master_id);

    open cur_dosage;
    fetch cur_dosage
    bulk collect into v_dosage;
    close cur_dosage;
    for i in 1..v_dosage.count() loop
        update gom_e2br3_g_k_4_r
        set
            g_k_4_r_6a = v_dosage(i).d_date,
            g_k_4_r_6b = 'd'
        where
            id = v_dosage(i).d_id;

    end loop;

    open cur_event;
    fetch cur_event
    bulk collect into v_event;
    close cur_event;
    for i in 1..v_event.count() loop
        update gom_e2br3_e
        set
            e_i_6a = v_event(i).e_date,
            e_i_6b = 'd'
        where
            id = v_event(i).e_id;

    end loop;

    open cur_latency;
    fetch cur_latency
    bulk collect into v_latency;
    close cur_latency;
    for i in 1..v_latency.count() loop
        update gom_e2br3_g_k_9_i
        set
            g_k_9_i_3_1a = v_latency(i).l_date_1,
            g_k_9_i_3_2a = v_latency(i).l_date_2,
            g_k_9_i_3_1b = 'd',
            g_k_9_i_3_2b = 'd'
        where
            id = v_latency(i).l_id;

    end loop;

exception
    when no_data_found then
        null;
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_AUTO_CALC_DRUG_DAYS', 4,
                                 'ERROR - GOM_AUTO_CALC_DRUG_DAYS - general error :  '
                                 || p_master_id
                                 || '  '
                                 || sqlerrm);
end;
/

