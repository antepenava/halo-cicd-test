create or replace editionable trigger halodb.trg_gom_attachment_delete_s3_special after
    delete on halodb.gom_attachment
    for each row
begin
    if :old.object_store_ref_key is not null then
        halo.gom_delete_s3_object(:old.object_store_ref_key);
    end if;
exception
    when others then
        null; /* HLP-4658 If errors cleanup up the storage the trigger should not block the deletion from gom_attachment */
end;
/

alter trigger halodb.trg_gom_attachment_delete_s3_special enable;


-- sqlcl_snapshot {"hash":"ad8a88061d27ef6148cd46921a6bfc80357eb5e5","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_DELETE_S3_SPECIAL","schemaName":"HALODB","sxml":""}