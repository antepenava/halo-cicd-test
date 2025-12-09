alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;


-- sqlcl_snapshot {"hash":"3867b60d1c4fb42874a56e897965bc23ecff9db5","type":"REF_CONSTRAINT","name":"GOM_PROCESS_REVIEW_COMMENTS_FK","schemaName":"HALODB","sxml":""}