Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB71606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G1wIMIRc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vF8h3jQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xMtf9R6T05mqg00LjhvRi2VwI6tiyBB7JojkO6BIuF0=; b=G1wIMIRcxWMIPzEUzxJ7T6ykBQ
	2InR32NuWcJ2GJbMnE6StTuZTnqlk7jpL2D4dyzKZSsNPNCVb8O16ZdzsjscjmayXgpt8RtTFrQs3
	a2w7+d1hefenXOiDnM2DmaJgGmGVyOVzsNts8nCQ1qGq3V/HA5nYzSC7AcIOPs2gSfZT/eYYMQblE
	qVgRrYVerML3w1rLuroZ6T8Z9InrGDo+Yi2CCxuuy6yGVkiJZ7I/3uVO2g1uZ2vz+lFyE2jQ/e32t
	bRfkuYCc3x6P/G0kqEEtLBXGpRwhRcrvUQbwG4Ws04V/9j+ivvK3w8u7mw/zVMvcKBXbEb4IhKBb3
	UVN0j9cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVk-00000002sXC-0s7J;
	Sat, 12 Dec 2026 10:39:28 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVg-00000002sUv-0N4x
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:39:27 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1074421f8f.0
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071962; x=1797676762; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=vF8h3jQtMryJmNJT+NUipALIgVdRX5MzGfDCless2eHwWbYoS13tVQWYb6fKbIFO+8
         Ksc3npSNXMjJEGbgvHjPVHTteJzRi0uT4bNaNKXkvxRAcdiQQnEoa8OE0Z1JdQqDS7/G
         DN5YX2tifmoLtcrvNydiWU/ZK+NimGY3rpf+0G7VqGfz7u0zAmuCznfsRqXusf+Bsy0B
         ep+SUKmbJiMOEnDYES9tc3vStd3PON6Zmd4pdc/O1K1P/sCsUWKCM63Nu1VKMJeTwEEW
         gyvILPr/EtDN0TtiSph9WVZxmL7GE1Y5IXzCzVrqK1T9jMmkDO5FyeyUVGo9sQXWD+TP
         docA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071962; x=1797676762;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=QZ0pyvHdmdKVgvbPSvCuYB9U+TVQtbfUTxoR9TqsfWCiPSd/aaBjVrPEPxZl7xLOQW
         XaSHdqY7MpTbdn57jlIcskHREszV+YHqUsAsTOJuUcENkn7W1rRw6EAWMzWHy9Jzjvz7
         NgVuAbD+xA4PsAqPJvl1BPCCY95mjo3mwLgm+YGe8EMRD14UULrGJehfBzIOGY/sN5AU
         LkRb+nam7oFyMkL08gUNZe80jSvPu3ZQttrPx4V6Tt0u1zx87Oqem6UGVxUn2ZF4sipj
         8dUNIuHEaVtmi7PSUnWx4GjtBscDIp0TihWunoY3d+JJPKLBnd7+SsTC9TtX9Ett/SoA
         p0wg==
X-Forwarded-Encrypted: i=1; AL+hErGldFYfTTnvDw1tTX7hajaaebK370HLkHXvM2DNfJhhBukQ5/Oc8woPbfKaAWvALuynswaMVklopbE=@lists.infradead.org
X-Gm-Message-State: AB4q+uG95a+zm6tBZlL1w6ciyjOdgbWn8Vz3dYmem+HvEJZApwnVTTwv
	gFxcbbCe1jmm/QgPdviKf7qtOnE7xeltdGLWuabF7eCd08Kwotu1raetb078jPlxr9I=
X-Gm-Gg: AZFdTZdzzW0lq/2zEGOBtKH6a3vHp9JfzbJRvsb2LWm/Uu22rDQFbzupUA6gZT1uI+p
	LJ2xpdwQDqNQL41w9DYOsYtHnUo/+YowHGHwhm6uydUbddvN1KBZasEVpch5JPASW20Qgk6zBYh
	2YASFXB+CirTZn39JDOGa619rmzBGU3aKlKDksOp+iq1QK9W0cMeykntSCHuot4oO61PFFHLNh9
	TLOWHTpPM656Cr2OPguP5sLgi6XO/GXBjCq5+RNaJ8TdQn0+MSQiFV8KsFM5n+tox2TEOU2qfYm
	MCEFlEUjSKHaLBgcDL7QzurzuY6fKmDSWEXzKJSQzHchRQG3c0jPrOvqWrGYgMxYko/ZodokHeD
	tOfSbb4yb/7vL0Iz2aSTuG+P+ArGaBzILnZam6cRGYC3veYRY9L6+QRHYiYfnSMZddqeaJ9ifBU
	Psg5qq1yhv3JxRGrQtUWq0C0q99Pfvm4/BZVsFCI/OlXNvdxsQE5TQxjmZvRQ1W3VFZHxwTTv27
	HzRkMmlno8yB5SG/NYiPTr6kNIeDjKQEnsv+vU8sTP6U6eh9r68KW62wtsR9bvzVWpxfuyNK9Mx
	e8L4NpbsY3JyyoCcZbE4E3dS2rxt6/wU6xxadwo4EnhnvLNemCt9UuPEZXVhaxQpBisdFDl18yh
	BIrMt/4ytUoL/k2lpnj5VLeraCzm2sw==
X-Received: by 2002:a05:6000:1861:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e4e6a969d1mr2921092f8f.40.1797071962255;
        Sat, 12 Dec 2026 02:39:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11765045f8f.22.2026.12.12.02.39.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:21 -0800 (PST)
Message-ID: <da703860-6b18-4b48-989c-d3b5a386a2c9@linaro.org>
Date: Sat, 12 Dec 2026 11:39:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-10-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261212103055.170862-10-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023924_232536_35E9EFE6 
X-CRM114-Status: GOOD (  13.66  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 11:30, Lucas Tanure wrote:
> The first USB controller of the Amlogic T7 has a USB 3 port, but its
> PHY is not described. USB 3 devices on that port connect only at high
> speed, and the SuperSpeed root hub stays empty.
> 
> The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
> from the 100MHz PCIe reference clock.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
>   1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 28c98ce13526..1d18db52fbd4 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -4,6 +4,7 @@
>    */
>   
>   #include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/phy/phy.h>
>   #include <dt-bindings/power/amlogic,t7-pwrc.h>
>   #include "amlogic-t7-reset.h"
>   #include <dt-bindings/clock/amlogic,t7-scmi.h>
> @@ -267,8 +268,8 @@ usb0: usb@fde00000 {
>   			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
>   			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
>   			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
> -			phys = <&usb2_phy0>;
> -			phy-names = "usb2-phy";
> +			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
> +			phy-names = "usb2-phy", "usb3-phy";
>   			usb2-lpm-disable;
>   			status = "disabled";
>   		};
> @@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
>   				#phy-cells = <0>;
>   			};
>   
> +			usb3_pcie_phy: phy@62000 {
> +				compatible = "amlogic,t7-usb3-pcie-phy";
> +				reg = <0x0 0x62000 0x0 0x2000>,
> +				      <0x0 0x3a080 0x0 0x20>;
> +				clocks = <&pcie CLKID_PCIE_PLL>;
> +				clock-names = "ref_clk";
> +				resets = <&reset RESET_PCIE1_PHY>,
> +					 <&reset RESET_PCIE1_APB>;
> +				reset-names = "phy", "apb";
> +				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
> +				assigned-clock-rates = <100000000>;
> +				#phy-cells = <1>;
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
