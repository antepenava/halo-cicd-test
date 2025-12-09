-- liquibase formatted sql
-- changeset HALO:1764329074330 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_signal_notification_requirements.sql
-- sqlcl_snapshot src/database/halo/views/view_signal_notification_requirements.sql:null:2f48839bf5eb705c2c2efeb6f0e00b28f91b6684:create

create or replace force editionable view halo.view_signal_notification_requirements (
    "Record ID",
    "Title",
    "Record type",
    "Countries",
    "Destination",
    "1. IS SIGNAL NOTIFICATION ACTIVITIES REQUIRED?",
    "2. IS SIGNAL NOTIFICATION REQUIRED FOR MARKETED PRODUCTS?",
    "2a. EMERGING SAFETY ISSUES?",
    "2b. TIMELINE",
    "2c OTHER TIMELINE (PLEASE SPECIFY)",
    "2d. SIGNALS VALIDATED BY HQ?",
    "2e. TIMELINE",
    "2f. OTHER TIMELINE (PLEASE SPECIFY)",
    "2g. SIGNALS IDENTIFIED BY OTHER HA?",
    "2h. TIMELINE",
    "2i. OTHER TIMELINE (PLEASE SPECIFY)",
    "3. IS SIGNAL NOTIFICATION REQUIRED FOR CLIN PRODUCTS",
    "3a. EMERGING SAFETY ISSUES?",
    "3b. TIMELINE",
    "3c. OTHER TIMELINE (PLEASE SPECIFY)",
    "3d. SIGNALS VALIDATED BY HQ?",
    "3e. TIMELINE",
    "3f OTHER TIMELINE (PLEASE SPECIFY)",
    "3g. SIGNALS IDENTIFIED BY OTHER HA?",
    "3h. TIMELINE",
    "3i. OTHER TIMELINE (PLEASE SPECIFY)",
    "4. OTHER ACTIVITIES REQUIRED",
    "4a. OTHER ACTIVITIES - SPECIFY",
    "Implemented",
    "Notes",
    "Agreement implementation notes",
    "QMS documents in scope",
    "Final approved",
    master_orgentity_id,
    "Created by",
    "Current task",
    "2j. Signals being refuted?",
    "2k. TIMELINE",
    "2l. Signals leading to label update?",
    "2m. TIMELINE"
) as
    select
        gm.master_id                                                            as "Record ID",
        gm.master_title                                                         as "Title",
        gm.type                                                                 as "Record type",
        gm.territory                                                            as "Countries",
        gm.dest_orgentity                                                       as "Destination",
        gom_get_multi_val_lov(child_num_20, 'YESNO')                            as "1. IS SIGNAL NOTIFICATION ACTIVITIES REQUIRED?",
        gom_get_multi_val_lov(child_num_1, 'YESNO')                             as "2. IS SIGNAL NOTIFICATION REQUIRED FOR MARKETED PRODUCTS?"
        ,
        gom_get_multi_val_lov(child_num_2, 'YESNO')                             as "2a. EMERGING SAFETY ISSUES?",
        apex_item.text_from_lov(child_num_3, 'SIGNAL_TIMELINE_EMERGING', null)  as "2b. TIMELINE",
        child_char255_10                                                        as "2c OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_4, 'YESNO')                             as "2d. SIGNALS VALIDATED BY HQ?",
        apex_item.text_from_lov(child_num_5, 'SIGNAL_TIMELINE_VALIDATED', null) as "2e. TIMELINE",
        child_char255_11                                                        as "2f. OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_6, 'YESNO')                             as "2g. SIGNALS IDENTIFIED BY OTHER HA?",
        apex_item.text_from_lov(child_num_7, 'SIGNAL_TIMELINE_OTHER', null)     as "2h. TIMELINE",
        child_char255_12                                                        as "2i. OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_8, 'YESNO')                             as "3. IS SIGNAL NOTIFICATION REQUIRED FOR CLIN PRODUCTS"
        ,
        gom_get_multi_val_lov(child_num_9, 'YESNO')                             as "3a. EMERGING SAFETY ISSUES?",
        apex_item.text_from_lov(child_num_10, 'SIGNAL_TIMELINE_CLINICAL', null) as "3b. TIMELINE",
        child_char255_13                                                        as "3c. OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_11, 'YESNO')                            as "3d. SIGNALS VALIDATED BY HQ?",
        apex_item.text_from_lov(child_num_12, 'SIGNAL_TIMELINE_CLINICAL', null) as "3e. TIMELINE",
        child_char255_14                                                        as "3f OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_13, 'YESNO')                            as "3g. SIGNALS IDENTIFIED BY OTHER HA?",
        apex_item.text_from_lov(child_num_14, 'SIGNAL_TIMELINE_CLINICAL', null) as "3h. TIMELINE",
        child_char255_15                                                        as "3i. OTHER TIMELINE (PLEASE SPECIFY)",
        gom_get_multi_val_lov(child_num_15, 'YESNO')                            as "4. OTHER ACTIVITIES REQUIRED",
        child_char4000_1                                                        as "4a. OTHER ACTIVITIES - SPECIFY",
        child_char255_4                                                         as "Implemented",
        child_char4000_3                                                        as "Notes",
        child_char4000_9                                                        as "Agreement implementation notes",
        gom_get_multi_val_lov(child_char4000_10, 'QMS DOCUMENTS')               as "QMS documents in scope",
        decode(master_workflow_complete, 1, 'Yes', 'No')                        as "Final approved",
        gm.master_orgentity_id                                                  master_orgentity_id,
        gm.creator                                                              "Created by",
        gm.current_task_name                                                    "Current task",
        decode(child_num_16, 1, 'Yes', 0, 'No',
               null)                                                            as "2j. Signals being refuted?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_17
        )                                                                       as "2k. TIMELINE",
        decode(child_num_21, 1, 'Yes', 0, 'No',
               null)                                                            as "2l. Signals leading to label update?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 72
                and lv_numval1 = child_num_22
        )                                                                       as "2m. TIMELINE"
    from
             gom_process_child
        join view_gom_process_master_approved gm on gm.master_id = child_id
                                                    and gm.revision = child_revision
    where
            nvl(gm.master_deactivated, 0) = 0
        and page_id = 78;

