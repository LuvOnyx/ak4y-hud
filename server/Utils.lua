-- QBox Framework Integration
exports.qbx_core:GetCoreObject()

function registerServerCallback(name, cb)
    lib.callback.register(name, cb)
end