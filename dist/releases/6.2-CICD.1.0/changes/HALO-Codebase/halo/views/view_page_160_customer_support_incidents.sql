-- liquibase formatted sql
-- changeset HALO:1764329064219 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_160_customer_support_incidents.sql
-- sqlcl_snapshot src/database/halo/views/view_page_160_customer_support_incidents.sql:null:2a8b8a9a077896a52dfae5c4f410cd295aad90a4:create

create or replace force editionable view halo.view_page_160_customer_support_incidents (
    requester_name,
    requester_email,
    customer_refernce_id,
    application,
    environment,
    request_priority,
    issue_category,
    additional_comments,
    master_id,
    revision,
    current_revision
) as
    select
        gpc.child_char255_1        as requester_name,
        gpc.child_char255_2        as requester_email,
        gpc.child_char255_3        as customer_refernce_id,
        gpc.child_char255_4        as application,
        gpc.child_char255_5        as environment,
        decode(gpc.child_num_1, 3, 'High', 2, 'Medium',
               1, 'Low')           as request_priority,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 100
                and lv_numval1 = gpc.child_num_2
        )                          as issue_category,
        gpc.child_char4000_2       as additional_comments,
        gpc.child_id               as master_id,
        gpc.child_revision         as revision,
        gpc.child_current_revision as current_revision
    from
        gom_process_child gpc
    where
            child_current_revision = 1
        and page_id = 160;

