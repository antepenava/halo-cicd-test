-- liquibase formatted sql
-- changeset HALO:1764329056412 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_intake_records.sql
-- sqlcl_snapshot src/database/halo/views/view_intake_records.sql:null:8a13dec8c2d782c41cb659ddc0a9b58d474e61c6:create

create or replace force editionable view halo.view_intake_records (
    "Revision",
    "Title",
    "Type",
    "Unique ID",
    "Organization",
    "Territory",
    "Workflow",
    "Due date",
    "Sender organization",
    "Sender type",
    "Current task",
    "Transmission date",
    "Received",
    "Report type",
    "Original filename",
    "World wide unique ID",
    "Message ID",
    "Sender identifier"
) as
    select
        vm.revision                                  "Revision",
        vm.master_title                              "Title",
        vm.type                                      as "Type",
        vm.master_id                                 as "Unique ID",
        vm.orgentity                                 as "Organization",
        vm.territory                                 as "Territory",
        vm.wf_name                                   as "Workflow",
        to_char(vm.master_duedate, 'DD-MON-YYYY')    as "Due date",
        vm.dest_orgentity                            as "Sender organization",
        (
            select
                type
            from
                view_master_types
            where
                type_id in (
                    select
                        master_type
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and master_id = vm.master_orgentity_dest_id
                )
        )                                            "Sender type",
        vm.current_task_name                         as "Current task",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'Transmission date'
        )                                            "Transmission date",
        to_char(vm.master_createtime, 'DD-MON-YYYY') "Received",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'Report type'
        )                                            "Report type",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'Original filename'
        )                                            "Original filename",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'WWUID'
        )                                            "World wide unique ID",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'DUP-SEARCH-ID'
        )                                            "Message ID",
        (
            select
                max(keyword)
            from
                gom_process_master_x_keywords
            where
                    master_id = vm.master_id
                and context = 'Sender identifier'
        )                                            "Sender identifier"
    from
        view_gom_process_master_all_rev vm
    where
        vm.master_coreprocess in ( 1 )
        and nvl(vm.master_deactivated, 0) = 0;

