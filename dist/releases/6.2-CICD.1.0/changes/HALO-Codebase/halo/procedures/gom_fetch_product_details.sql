-- liquibase formatted sql
-- changeset HALO:1764324930238 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_fetch_product_details.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_fetch_product_details.sql:null:6d2b06b61300fc07d7fca66fa52800732151492b:create

create or replace procedure halo.gom_fetch_product_details (
    p_master_id in number,
    p_revision  in number,
    p_study_id  in number default null,
    p_study_arm in number default null
) is 
 ------------------------------------------------ 
-- Purpose:           Fetches product details substance, formulation, dose, dose unit, route of admin. 
-- Input/Output:      p_product_id: ID of the product to link 
--                    p_study_id: ID of the selected study
-- Version:            1.0, 2024-03-22 
--                     2.0, 2025-02-18 VK cleaned and reformated the logic on apex page and procedure to be in a single place HLP-12415
------------------------------------------------  
    l_product_id number;
    l_blinded    number;
    l_study_arm  number;
begin
    select
        max(nvl(p.blinding_status, 0))
    into l_blinded
    from
        gom_process_master           gpm
        left join gom_process_master_x_product p on gpm.master_id = p.gxp_master_id
                                                    and gpm.revision = p.gxp_revision
    where
            gpm.master_id = p_study_id
        and gpm.current_revision = 1
    group by
        p.gxp_master_id;

    if p_study_arm is null then
        begin
            select
                min(study_arm)
            into l_study_arm
            from
                     gom_process_master gpm
                join gom_process_master_x_product p on gpm.master_id = p.gxp_master_id
                                                       and gpm.revision = p.gxp_revision
            where
                    gpm.master_id = p_study_id
                and gpm.current_revision = 1
            group by
                p.gxp_master_id;

        exception
            when no_data_found then
                l_study_arm := null;
        end;

    else
        l_study_arm := p_study_arm;
    end if;

    gom_write_log('INFO: GOM_FETCH_PRODUCT_DETAILS:    MASTER_ID '
                  || p_master_id
                  || ' Revision  '
                  || p_revision
                  || ' study_id '
                  || p_study_id
                  || ' study_arm ' || l_study_arm);

    if p_study_id is not null then
        delete from gom_e2br3_g_k
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from gom_e2br3_g_k_2_3_r
        where
                master_id = p_master_id
            and revision = p_revision;

        delete from gom_e2br3_g_k_4_r
        where
                master_id = p_master_id
            and revision = p_revision;

        if l_blinded = 0 then -- study is unblinded

            for rec_pro in (
                select
                    product_id,
                    product,
                    suspect,
                    blinding_status,
                    rownum seq_num,
                    rownum sort_order
                from
                    (
                        select
                            sp.product_id,
                            sp.product,
                            decode(product_type, 4, 2, 1) suspect,
                            decode(p.blinding_status, 1, 'true', 0, 'false',
                                   null)                  blinding_status
                        from
                            gom_process_master_x_product p,
                            view_products                sp,
                            gom_process_master           gpm
                        where
                                gpm.master_id = p.gxp_master_id
                            and gpm.revision = p.gxp_revision
                            and gpm.current_revision = 1
                            and p.gxp_product_id = sp.product_id
                            and gpm.master_id = p_study_id
                            and ( p.study_arm = l_study_arm
                                  or l_study_arm is null )
                    )
            ) loop
                insert into gom_e2br3_g_k (
                    master_id,
                    revision,
                    g_k_2_2,
                    g_k_1,
                    g_k_2_5,
                    seq_num,
                    sort_order
                ) values ( p_master_id,
                           p_revision,
                           rec_pro.product,
                           rec_pro.suspect,
                           rec_pro.blinding_status,
                           rec_pro.seq_num,
                           rec_pro.sort_order ) returning id into l_product_id;

                icsr_coding.code_icsr_drug(
                    p_master_id => p_master_id,
                    p_revision  => p_revision,
                    p_drug_id   => l_product_id
                );

            end loop;
        elsif l_blinded = 1 then -- study is blinded
         --Add blinded products together
            insert into gom_e2br3_g_k (
                master_id,
                revision,
                g_k_2_2,
                g_k_1,
                g_k_2_5,
                seq_num,
                sort_order
            )
                select
                    master_id,
                    revision,
                    products,
                    suspect,
                    blinding_status,
                    rownum,
                    rownum
                from
                    (
                        select
                            p_master_id master_id,
                            p_revision  revision,
                            listagg(sp.product, ' or ' on overflow truncate '!!!' without count) within group(
                            order by
                                gxp_product_id
                            )           as products,
                            1           suspect,
                            decode(
                                max(p.blinding_status),
                                1,
                                'true',
                                0,
                                'false',
                                null
                            )           blinding_status
                        from
                                 gom_process_master_x_product p
                            join view_products      sp on p.gxp_product_id = sp.product_id
                            join gom_process_master gpm on gpm.master_id = p.gxp_master_id
                                                           and gpm.revision = p.gxp_revision
                        where
                                gpm.current_revision = 1
                            and gpm.master_id = p_study_id
                            and p.blinding_status = 1
                            and ( p.study_arm = l_study_arm
                                  or l_study_arm is null )
                        group by
                            p.gxp_master_id
                    );
         
         --Add other products separately
            insert into gom_e2br3_g_k (
                master_id,
                revision,
                g_k_2_2,
                g_k_1,
                seq_num,
                sort_order
            )
                select
                    master_id,
                    revision,
                    products,
                    suspect,
                    rownum,
                    rownum
                from
                    (
                        select
                            p_master_id                   master_id,
                            p_revision                    revision,
                            sp.product                    as products,
                            decode(product_type, 4, 2, 1) suspect
                        from
                                 gom_process_master_x_product p
                            join view_products      sp on p.gxp_product_id = sp.product_id
                            join gom_process_master gpm on gpm.master_id = p.gxp_master_id
                                                           and gpm.revision = p.gxp_revision
                        where
                                gpm.current_revision = 1
                            and gpm.master_id = p_study_id
                            and nvl(p.blinding_status, 0) = 0
                            and ( p.study_arm = l_study_arm
                                  or l_study_arm is null )
                    );

            for mpd in (
                select
                    id
                from
                    gom_e2br3_g_k
                where
                        master_id = p_master_id
                    and revision = p_revision
            ) loop
                icsr_coding.code_icsr_drug(
                    p_master_id => p_master_id,
                    p_revision  => p_revision,
                    p_drug_id   => mpd.id
                );
            end loop;

        end if;

        update gom_e2br3_c
        set
            study_arm = l_study_arm,
            study_id = p_study_id
        where
                master_id = p_master_id
            and revision = p_revision;

    end if;

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
    when others then
        raise_application_error(-20001,
                                ' ERROR in GOM_FETCH_PRODUCT_DETAILS, please review the study configuration ' || dbms_utility.format_error_backtrace
                                ());
end gom_fetch_product_details;
/

