import { useId } from "react";

export const Tooltip = ({ text, children, className = "" }) => {
  const tooltipId = useId();

  return (
    <span className={`group relative inline-block ${className}`}>
      {children(tooltipId)}
      <span
        id={tooltipId}
        role="tooltip"
        className="pointer-events-none invisible absolute bottom-full left-1/2 z-20 mb-3 w-56 -translate-x-1/2 rounded-xl border border-gray-700/50 bg-gray-800/95 p-3 text-left text-xs leading-relaxed text-gray-300 opacity-0 shadow-xl backdrop-blur transition-all duration-300 group-hover:visible group-hover:opacity-100 group-focus-within:visible group-focus-within:opacity-100 sm:w-64"
      >
        <span className="absolute inset-0 rounded-xl bg-gradient-to-r from-primary-600/20 to-purple-600/20"></span>
        <span className="relative">{text}</span>
        <span className="absolute left-1/2 top-full -mt-1 h-2 w-2 -translate-x-1/2 rotate-45 border-b border-r border-gray-700/50 bg-gray-800"></span>
      </span>
    </span>
  );
};
