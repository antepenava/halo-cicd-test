create index halodb.idx_gom_activity_reg_last_modified_date on
    halodb.gom_activity_reg (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"56941d0923691156e47fbcfad75505f9abd275d0","type":"INDEX","name":"IDX_GOM_ACTIVITY_REG_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ACTIVITY_REG_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ACTIVITY_REG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}