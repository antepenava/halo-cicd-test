-- liquibase formatted sql
-- changeset HALO:1764246485232 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_fetch_study_details.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_fetch_study_details.sql:null:9029a710183af53361204ae59e39346bc783d891:create

create or replace procedure halo.gom_fetch_study_details (
    p_master_id in number,
    p_revision  number,
    p_study_id  number
) is 
 ------------------------------------------------ 
-- Purpose:           Fetches studies from clinical studies into ICSR based on selected study. 
-- Input/Output:      p_product_id: ID of the product to link 
--                    p_study_id: ID of the selected study
-- Version:            1.0, 2023-09-01 
--                     2.0, 2025-09-18, HLP-15201 update GOM_E2BR3_C table wih study details
-- Changes:            
------------------------------------------------  

begin
    if
        p_study_id is not null
        and p_master_id is not null
    then
        delete from gom_e2br3_c_5_1_r
        where
                master_id = p_master_id
            and revision = p_revision;

        insert into gom_e2br3_c_5_1_r (
            master_id,
            revision,
            c_5_1_r_3,
            c_5_1_r_1,
            c_5_1_r_2
        )
            select
                p_master_id,
                p_revision,
                study_registration_type,
                study_registration_number,
                study_registration_country
            from
                gom_process_master             gpm,
                gom_process_master_x_study_reg reg
            where
                    gpm.master_id = reg.master_id
                and gpm.revision = reg.revision
                and gpm.current_revision = 1
                and gpm.master_id = p_study_id;

        for z in (
            select
                protocol_num,
                protocol_title,
                other_study_type,
                study_type_id
            from
                gom_process_master gpm
                left join gom_study          gs on gpm.master_id = gs.master_id
                                          and gpm.revision = gs.revision
            where
                    gpm.master_id = p_study_id
                and gpm.current_revision = 1
        ) loop
            update gom_e2br3_c
            set
                study_id = p_study_id,
                c_5_3 = z.protocol_num,
                c_5_2 = z.protocol_title,
                c_5_4_kr_1 = z.other_study_type,
                c_5_4 = z.study_type_id
            where
                    master_id = p_master_id
                and revision = p_revision;

        end loop;

    end if;
exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end gom_fetch_study_details;
/

