using System;
using System.Reflection;
using Rhino;
using Rhino.PlugIns;
using Rhino.UI;

namespace RhinoAIStudioDock
{
    public sealed class RhinoAIStudioDockPlugIn : PlugIn
    {
        public static RhinoAIStudioDockPlugIn Instance { get; private set; }

        public RhinoAIStudioDockPlugIn()
        {
            Instance = this;
        }

        protected override LoadReturnCode OnLoad(ref string errorMessage)
        {
            try
            {
                Panels.RegisterPanel(
                    this,
                    typeof(RhinoAIStudioPanel),
                    "MAI-X V2 Native",
                    (Assembly)null,
                    null,
                    PanelType.System
                );

                RhinoApp.WriteLine("MAI-X V2 native dock registered.");
                return LoadReturnCode.Success;
            }
            catch (Exception ex)
            {
                errorMessage = ex.ToString();
                return LoadReturnCode.ErrorShowDialog;
            }
        }
    }
}
