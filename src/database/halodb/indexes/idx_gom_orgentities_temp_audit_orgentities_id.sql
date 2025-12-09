create index halodb.idx_gom_orgentities_temp_audit_orgentities_id on
    halodb.gom_orgentities_temp_audit (
        orgentities_id
    );


-- sqlcl_snapshot {"hash":"b9d36d7e4aa295bc57feb7151e77b2f2b3965005","type":"INDEX","name":"IDX_GOM_ORGENTITIES_TEMP_AUDIT_ORGENTITIES_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITIES_TEMP_AUDIT_ORGENTITIES_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORGENTITIES_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}