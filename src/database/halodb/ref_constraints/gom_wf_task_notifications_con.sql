alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_con
        foreign key ( usergroup_id )
            references halodb.gom_usergroups ( usergroup_id )
        disable;


-- sqlcl_snapshot {"hash":"144ea7895400e36b280a14f121a1b6d5d3a85022","type":"REF_CONSTRAINT","name":"GOM_WF_TASK_NOTIFICATIONS_CON","schemaName":"HALODB","sxml":""}