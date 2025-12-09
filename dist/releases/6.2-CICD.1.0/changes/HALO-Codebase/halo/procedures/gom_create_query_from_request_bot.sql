-- liquibase formatted sql
-- changeset HALO:1764324919270 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_query_from_request_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_query_from_request_bot.sql:null:03078efdf9ac8b23754644d3f68831499ae616f2:create

create or replace procedure halo.gom_create_query_from_request_bot (
    p_instance_id number
) is 
------------------------------------------------ 
-- Purpose:            Automation procedure to create or reinitiate cmq/nmq query workflow records based on request approval
-- Input/Output:       p_instance_id: The ID of the workflow task instance triggering the update 
-- Changes:            1.0, 2023-12-03 Created (JD) 
--                     2.0, 2024-01-07 PSP, Removed p_child_num_2 => 102932, --draft	- The workflow status is now just using the workflow itself rather than a dedicated "Status" field.		 
--                     3.0, 2024-01-08 PSP, Added copy of Designee 
--                     4.0, 2024-03-10 PSP, Added new_query_name (child_char255_8) 
--                     5.0, 2024-03-15 JD, Updated DES_USER_LOGIN_ID query to retrieve from CHILD_CHAR255_1 / added audit log proc calls for new record 
--                     6.0, 2024-03-22 JD, NVS-970, Removed task instance note updates
--                     7.0, 2024-03-25 JD, Update for multi-user assignment
--                     8.0, 2024-10-17 PSP, NVS-1578 Updated to filter users on nvl(deleted,0) = 0 - taking blank values into account (i.e., from migrated users)
--                     9.0, 2025-06-25 AJ, HLP-12930 Changed to handle both Medical term collection and drug term collection records. 
--                    10.0, 2025-08-09 AJ, HLP-14672 Added the if in update query section to update thechild table correct page id.
------------------------------------------------  
    v_master_id          number := gom_get_instance_master_id(p_instance_id);
    v_master_revision    number := gom_current_prec_revision(gom_get_instance_master_id(p_instance_id));
    v_wf_coreprocess     number := 20; -- Term Collections
    v_req_wf_id          number := 2584; -- Create New Query Request
--v_trg_wf_id NUMBER;
--v_cmq_wf_id NUMBER := 2586; -- Custom MedDRA Query (CMQ)
--v_nmq_wf_id NUMBER := 2585; -- Novartis MedDRA Query (NMQ)
    v_req_page_id        number := 251; /*changed from 5902 - source page id changed - see hlp-8592;*/
    v_trg_page_id        number := 291;
    v_trg_drug_page_id   number := 299; --Drug
    v_new_master_id      number;
    v_new_revision       number;
    v_new_instance       number;
--v_trg_master_type_id NUMBER;
    v_count              number;
    v_query_upd_revision number;
    v_assign_exists      number;
    v_link_exists        number;
    v_wf_task_id         number;
    type_id              number := 103307;
    retire_type_id       number := 103347;
    prom_type_id         number := 103346;
    reac_type_id         number := 103344;
    uptd_type_id         number := 103308;
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    gom_write_log('INFO: GOM_CREATE_QUERY_FROM_REQUEST_BOT. Start processing query records');
    for z in (
        select
            req_m.master_id,
            req_m.master_title,
            req_m.revision,
            req_m.master_orgentity_id,
            trunc(req_m.master_createtime) req_created,
            req_m.master_created_by        req_user_login_id,
            (
                select
                    user_fullname
                from
                    gom_users
                where
                    user_login_id = req_m.master_created_by
            )                              req_user_fullname,
            (
                select
                    user_email
                from
                    gom_users
                where
                    user_login_id = req_m.master_created_by
            )                              req_user_email,
            (
                select
                    master_type
                from
                    gom_process_master
                where
                        master_id = v_master_id
                    and revision = v_master_revision
            )                              request_wf_type,
            req_c.child_char255_1          des_user_ids,
	--req_c.child_num_5 query_type,
            req_c.child_char255_6          req_query_name,
            req_c.child_char255_7          query_name,
            req_c.child_char255_8          new_query_name,
            req_c.child_char4000_2         query_notes,
            req_c.child_num_6              query_standard_label,
            req_c.child_num_8              query_request_assessment,
            req_c.child_num_11             wf_type, -- Term collection Details tab
            req_c.child_num_13             category, -- Accept/Reject tab
            req_c.child_num_5              query_type, -- Accept/Reject tab
	--(select LV_CHARVAL1 from gom_LV where LV_REFID = 103112 and LV_NUMVAL1 = req_c.child_num_8) query_request_assessment_txt,
            req_c.child_num_7              query_product_code,
            req_c.child_num_10             query_upd_record,
            (
                select
                    lv_numval2
                from
                    gom_lv
                where
                        lv_refid = 102840
                    and lv_numval1 = req_c.child_num_5
            )                              query_upd_wf,
            req_c.child_char255_5          query_assessment_reason,
            req_c.child_char255_3          query_assessed_by,
            req_c.child_char255_1          designee,
            (
                select
                    lv_numval4
                from
                    gom_lv
                where
                        lv_refid = 102840
                    and lv_numval1 = req_c.child_num_5
            )                              query_retire_wf,
            (
                select
                    lv_numval4
                from
                    gom_lv
                where
                        lv_refid = 116931
                    and lv_numval1 = req_c.child_num_5
            )                              query_product_retire_wf
	
	
    --(select type_id from view_master_types where TYPE_ID = 103307) type_id,
	
    --(select type_id from view_master_types where TYPE_ID = 103347) retire_type_id,
	
	--(select type_id from view_master_types where TYPE_ID = 103346) prom_type_id,
        
    --(select type_id from view_master_types where type = 'Reactivated' and wf_id = 
    --(Select LV_NUMVAL2 from gom_LV where LV_REFID = 102840 and LV_NUMVAL1 = req_c.child_num_5))reac_type_id
        from
            gom_process_master req_m,
            gom_process_child  req_c
        where
                req_m.master_id = req_c.child_id
            and req_m.revision = req_c.child_revision
            and req_c.page_id = v_req_page_id
            and req_m.current_revision = 1
            and req_m.master_id = v_master_id
    ) loop 

		--if z.query_request_assessment in (103120,103124) then -- (Creation of new CMQ Approved, Creation of new NMQ Approved)
        if
            z.wf_type in ( 2586, 3716 )
            and z.query_request_assessment = 117656
            and z.request_wf_type = 103130
        then -- (Creation of new CMQ Approved, Creation of new NMQ Approved)
		--> create record

			

				/*check if record is already linked to record in target wf*/
            select
                count(1)
            into v_link_exists
            from
                gom_process_master                m,
                gom_process_master_linked_records lr
            where
                    lr.master_id = v_master_id
                and lr.revision = v_master_revision
                and lr.linked_master_id = m.master_id
                and m.current_revision = 1
                and nvl(m.master_deactivated, 0) = 0
                and m.master_wf_id = z.wf_type;

            if v_link_exists = 0 then
                if z.wf_type = 2586 then 
				
						
						--create RECORD
                    gom_create_new_record(
                        p_wf_coreprocess => v_wf_coreprocess,
                        p_orgentity_id   => z.master_orgentity_id,
                        p_title          => z.query_name,
                        p_wf_id          => z.wf_type,
                        p_type           => type_id,
                        p_schedule       => 0,
                        p_new_record     => v_new_master_id
                    );

                    gom_create_child_record(
                        p_child_revision   => 1,
                        p_child_id         => v_new_master_id,
                        p_page_id          => v_trg_page_id,
                        p_child_num_9      => z.query_type,
                        p_child_char255_2  => z.query_name,
                        p_child_char255_1  => z.new_query_name,
                        p_child_num_10     => z.query_product_code,
                        p_child_num_8      => z.query_standard_label,
                        p_child_num_13     => z.category,
                        p_child_char255_11 => z.req_user_login_id,
                        p_child_date_3     => z.req_created,
                        p_child_num_1      => z.query_request_assessment,
                        p_child_char4000_2 => z.query_notes,
                        p_child_char255_3  => z.designee
                    );

                elsif z.wf_type = 3716 then 
						
						
						--create RECORD
                    gom_create_new_record(
                        p_wf_coreprocess => v_wf_coreprocess,
                        p_orgentity_id   => z.master_orgentity_id,
                        p_title          => z.query_name,
                        p_wf_id          => z.wf_type,
                        p_type           => type_id,
                        p_schedule       => 0,
                        p_new_record     => v_new_master_id
                    );

                    gom_create_child_record(
                        p_child_revision   => 1,
                        p_child_id         => v_new_master_id,
                        p_page_id          => v_trg_drug_page_id,
                        p_child_num_9      => z.query_type,
                        p_child_char255_2  => z.query_name,
                        p_child_char255_1  => z.new_query_name,
                        p_child_num_10     => z.query_product_code,
                        p_child_num_8      => z.query_standard_label,
                        p_child_num_20     => z.category,
                        p_child_char255_11 => z.req_user_login_id,
                        p_child_date_3     => z.req_created,
                        p_child_num_1      => z.query_request_assessment,
                        p_child_char4000_2 => z.query_notes,
                        p_child_char255_3  => z.designee
                    );

                end if;

					-- add linked record
                insert into gom_process_master_linked_records (
                    master_id,
                    linked_master_id,
                    revision,
                    linked_revision,
                    link_type_id
                ) values ( z.master_id,
                           v_new_master_id,
                           z.revision,
                           gom_current_prec_revision(v_new_master_id),
                           4 );
					

					--assign record to designee/requester (to restrict access and notification recipients)
                v_count := 0;
                for y in (
                    select
                        gu.user_login_id,
                        gu.user_id
                    from
                        gom_users gu,
                        (
                            select
                                column_value userid
                            from
                                table ( apex_string.split(z.des_user_ids, ':') )
                        )         userlist
                    where
                            gu.user_id = userlist.userid
                        and nvl(gu.deleted, 0) = 0
                ) loop
                    if v_count = 0 then
                        update gom_process_master
                        set
                            master_user_id = y.user_login_id
                        where
                                master_id = v_new_master_id
                            and current_revision = 1;

                        v_count := 1;
                    else
                        insert into gom_process_master_x_assignee (
                            gxa_master_user_id,
                            gxa_master_id,
                            gxa_revision,
                            assignment_type_id
                        ) values ( y.user_login_id,
                                   v_new_master_id,
                                   1,
                                   2 );

                    end if;
                end loop;
					
					--manually initiate workflow
                v_wf_task_id := gom_get_first_wf_task_id(z.wf_type);
                sdb_wf_new_task_instance(
                    workflow_id       => z.wf_type,
                    task_id           => v_wf_task_id,
                    processrecord_id  => v_new_master_id,
                    prec_revision     => 1,
                    v_instance_id_out => v_new_instance
                );  

					/*Removed as per ticket NVS-970*/
                    --update gom_wf_task_instance set WF_TASK_INSTANCE_NOTES = 'GOM_CREATE_QUERY_FROM_REQUEST_BOT: Query record created as per request ' || z.master_id || '.' where WF_TASK_INSTANCE_ID = v_new_instance; 

					--assign request record to record creator (to restrict access and notification recipients)
                update gom_process_master
                set
                    master_user_id = z.req_user_login_id
                where
                        master_id = v_master_id
                    and current_revision = 1;

                gom_process_child_aud_proc(p_master_id => v_new_master_id);
                gom_process_master_aud_proc(p_master_id => v_new_master_id);
            end if; --if v_link_exists = 0

			--end if; --z.query_upd_wf is not null
        elsif
            z.wf_type in ( 2586, 3716 )
            and z.query_request_assessment = 117656
            and z.request_wf_type = 102863
        then -- (Retirement of Query Approved)

			--initiate record (Note, we use the configured retirement workflow here )
            if
                ( z.query_retire_wf is not null
                  or z.query_product_retire_wf is not null )
                and z.query_upd_record is not null
            then		

				/*check if  record is already linked*/
                select
                    count(1)
                into v_link_exists
                from
                    gom_process_master                m,
                    gom_process_master_linked_records lr
                where
                        lr.master_id = v_master_id
                    and lr.revision = v_master_revision
                    and lr.linked_master_id = m.master_id
                    and m.current_revision = 1
                    and nvl(m.master_deactivated, 0) = 0
                    and m.master_id = z.query_upd_record;

                if v_link_exists = 0 then				

					--update gom_process_master set master_user_id = z.DES_USER_LOGIN_ID where master_id = z.query_upd_record and current_revision = 1;								

                    begin
                        select
                            revision
                        into v_query_upd_revision
                        from
                            gom_process_master
                        where
                                master_id = z.query_upd_record
                            and nvl(master_deactivated, 0) = 0
                            and current_revision = 1;

                    exception
                        when others then
                            v_query_upd_revision := null;
                    end;

                    if v_query_upd_revision is not null then					

						--assign record to designee/requester (to restrict access and notification recipients)

						/*v_count := 0;

						for y in (
						select gu.user_login_id, gu.user_id 
						from GOM_USERS gu,
						(SELECT COLUMN_VALUE USERID FROM TABLE(apex_string.split(z.DES_USER_IDS,':'))) USERLIST					
						where 
						gu.user_id = USERLIST.USERID and nvl(gu.deleted, 0) = 0
						)
						loop
							if v_count = 0 then		

								update gom_process_master set master_user_id = y.user_login_id where master_id = z.query_upd_record and current_revision = 1;
								v_count := 1;

							else

								select count(1) into v_assign_exists 
								from GOM_PROCESS_MASTER_X_ASSIGNEE 
								where GXA_MASTER_ID = z.query_upd_record
								and GXA_REVISION = v_query_upd_revision
								and GXA_MASTER_USER_ID = y.user_login_id;

								if v_assign_exists = 0 then

									insert into GOM_PROCESS_MASTER_X_ASSIGNEE (GXA_MASTER_USER_ID, GXA_MASTER_ID, GXA_REVISION, ASSIGNMENT_TYPE_ID)
									VALUES (y.user_login_id, z.query_upd_record, v_query_upd_revision, 2);

								end if;

							end if;

						end loop;		*/

                        if z.wf_type = 2586 then
                            gom_restart_workflow(
                                p_master_wf_id     => z.query_retire_wf,
                                p_master_id        => z.query_upd_record,
                                p_new_revision     => v_new_revision,
                                p_restart_children => 0
                            );
                        elsif z.wf_type = 3716 then
                            gom_restart_workflow(
                                p_master_wf_id     => z.query_product_retire_wf,
                                p_master_id        => z.query_upd_record,
                                p_new_revision     => v_new_revision,
                                p_restart_children => 0
                            );
                        end if;

						--update query child form
                        update gom_process_child
                        set
                            child_num_1 = z.query_request_assessment,
                            child_num_2 = 102932,
                            child_char255_11 = z.req_user_login_id,
                            child_date_3 = z.req_created,
                            child_char4000_2 = z.query_notes
                        where
                                child_id = z.query_upd_record
                            and child_revision = v_new_revision
                            and page_id = v_trg_page_id;

                        v_new_instance := gom_wf_current_task_inst_id(z.query_upd_record);
                        gom_complete_wf_step_bot(v_new_instance);

						/*Removed as per ticket NVS-970*/
						--update gom_wf_task_instance set WF_TASK_INSTANCE_NOTES = 'GOM_CREATE_QUERY_FROM_REQUEST_BOT: Re-open query record for retirement as per request ' || z.master_id || '.' where WF_TASK_INSTANCE_ID = v_new_instance; 

						-- add linked record
                        insert into gom_process_master_linked_records (
                            master_id,
                            linked_master_id,
                            revision,
                            linked_revision,
                            link_type_id
                        ) values ( z.master_id,
                                   z.query_upd_record,
                                   z.revision,
                                   gom_current_prec_revision(z.query_upd_record),
                                   4 );

						--assign request record to record creator (to restrict access and notification recipients)
                        update gom_process_master
                        set
                            master_user_id = z.req_user_login_id
                        where
                                master_id = v_master_id
                            and current_revision = 1;

                        if retire_type_id is not null then --Retired
                            update gom_process_master
                            set
                                master_type = retire_type_id
                            where
                                    master_id = z.query_upd_record
                                and revision = v_new_revision;

                        end if;

                    end if; --v_query_upd_revision is not null
                end if; --v_link_exists = 0
            end if; --query_retire_wf not null and query_upd_record not null
        elsif
            z.query_request_assessment in ( 117656 )
            and z.request_wf_type in ( 103110, 102867, 103131 )
        then --(CMQ Update Approved, NMQ Update Approved, Reactivation of Query Approved, CMQ Promotion to NMQ Approved)

			--initiate record
            if z.query_upd_record is not null then		

				/*check if record is already linked*/
                select
                    count(1)
                into v_link_exists
                from
                    gom_process_master                m,
                    gom_process_master_linked_records lr
                where
                        lr.master_id = v_master_id
                    and lr.revision = v_master_revision
                    and lr.linked_master_id = m.master_id
                    and m.current_revision = 1
                    and nvl(m.master_deactivated, 0) = 0
                    and m.master_id = z.query_upd_record;

                if v_link_exists = 0 then				

					--assign record to designee/requester (to restrict access and notification recipients)
					--update gom_process_master set master_user_id = z.DES_USER_LOGIN_ID where master_id = z.query_upd_record and current_revision = 1;

                    begin
                        select
                            revision
                        into v_query_upd_revision
                        from
                            gom_process_master
                        where
                                master_id = z.query_upd_record
                            and nvl(master_deactivated, 0) = 0
                            and current_revision = 1;

                    exception
                        when others then
                            v_query_upd_revision := null;
                    end;

                    if v_query_upd_revision is not null then					

						--assign record to designee/requester (to restrict access and notification recipients)

                        v_count := 0;
                        for y in (
                            select
                                gu.user_login_id,
                                gu.user_id
                            from
                                gom_users gu,
                                (
                                    select
                                        column_value userid
                                    from
                                        table ( apex_string.split(z.des_user_ids, ':') )
                                )         userlist
                            where
                                    gu.user_id = userlist.userid
                                and nvl(gu.deleted, 0) = 0
                        ) loop
                            if v_count = 0 then
                                update gom_process_master
                                set
                                    master_user_id = y.user_login_id
                                where
                                        master_id = z.query_upd_record
                                    and current_revision = 1;

                                v_count := 1;
                            else
                                select
                                    count(1)
                                into v_assign_exists
                                from
                                    gom_process_master_x_assignee
                                where
                                        gxa_master_id = z.query_upd_record
                                    and gxa_revision = v_query_upd_revision
                                    and gxa_master_user_id = y.user_login_id;

                                if v_assign_exists = 0 then
                                    insert into gom_process_master_x_assignee (
                                        gxa_master_user_id,
                                        gxa_master_id,
                                        gxa_revision,
                                        assignment_type_id
                                    ) values ( y.user_login_id,
                                               z.query_upd_record,
                                               v_query_upd_revision,
                                               2 );

                                end if;

                            end if;
                        end loop;

                        gom_restart_workflow(
                            p_master_wf_id     => z.wf_type,
                            p_master_id        => z.query_upd_record,
                            p_new_revision     => v_new_revision,
                            p_restart_children => 0
                        );

						--update query child form

                        if z.wf_type = 2586 then
                            update gom_process_child
                            set
                                child_num_1 = z.query_request_assessment,
                                child_num_2 = 102932,
                                child_char255_11 = z.req_user_login_id,
                                child_date_3 = z.req_created,
                                child_char4000_2 = z.query_notes
                            where
                                    child_id = z.query_upd_record
                                and child_revision = v_new_revision
                                and page_id = v_trg_page_id;

                        elsif z.wf_type = 3716 then
                            update gom_process_child
                            set
                                child_num_1 = z.query_request_assessment,
                                child_num_2 = 102932,
                                child_char255_11 = z.req_user_login_id,
                                child_date_3 = z.req_created,
                                child_char4000_2 = z.query_notes
                            where
                                    child_id = z.query_upd_record
                                and child_revision = v_new_revision
                                and page_id = v_trg_drug_page_id;

                        end if;

                        v_new_instance := gom_wf_current_task_inst_id(z.query_upd_record);

						/*Removed as per ticket NVS-970*/
						--update gom_wf_task_instance set WF_TASK_INSTANCE_NOTES = 'GOM_CREATE_QUERY_FROM_REQUEST_BOT: Re-open query record for update as per request ' || z.master_id || '.' where WF_TASK_INSTANCE_ID = v_new_instance; 

						-- add linked record
                        insert into gom_process_master_linked_records (
                            master_id,
                            linked_master_id,
                            revision,
                            linked_revision,
                            link_type_id
                        ) values ( z.master_id,
                                   z.query_upd_record,
                                   z.revision,
                                   gom_current_prec_revision(z.query_upd_record),
                                   4 );

						--assign request record to record creator (to restrict access and notification recipients)
                        update gom_process_master
                        set
                            master_user_id = z.req_user_login_id
                        where
                                master_id = v_master_id
                            and current_revision = 1;

                        if z.request_wf_type = 103131 then --Promoted
                            update gom_process_master
                            set
                                master_type = prom_type_id
                            where
                                    master_id = z.query_upd_record
                                and revision = v_new_revision;

                        end if;

                        if z.request_wf_type = 103110 then --Reactivated
                            update gom_process_master
                            set
                                master_type = reac_type_id
                            where
                                    master_id = z.query_upd_record
                                and revision = v_new_revision;

                        end if;

                        if z.request_wf_type = 102867 then --Updated
                            update gom_process_master
                            set
                                master_type = uptd_type_id
                            where
                                    master_id = z.query_upd_record
                                and revision = v_new_revision;

                        end if;

                    end if; --v_query_upd_revision is not null
                end if; --v_link_exists = 0
            end if; --query_upd_wf not null and query_upd_record not null
        elsif z.query_request_assessment in ( 103126 ) then --(Request Rejected)
			--> only update request record assignment for notification					

			--assign request record to record creator (to restrict access and notification recipients)
            update gom_process_master
            set
                master_user_id = z.req_user_login_id
            where
                    master_id = v_master_id
                and current_revision = 1;

        else
			--> no action	

            null;
        end if;
    end loop;

    update gom_wf_task_instance
    set
        wf_task_instance_notes = 'GOM_CREATE_QUERY_FROM_REQUEST_BOT: Query request automation task completed.'
    where
        wf_task_instance_id = p_instance_id; 
			-- Done! Complete the workflow step and move to next task 
    gom_complete_wf_step_bot(p_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_CREATE_QUERY_FROM_REQUEST_BOT - Error processesing record '
                      || v_master_id
                      || ' - ' || sqlerrm);
end;
/

