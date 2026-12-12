Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CA9606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Za5VVpxn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EZ17ZojX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RsGv9MZB4BnINsMkTYJ2hK5s4vZ7w/lbsGH7DLNwMEE=; b=Za5VVpxnv5nE7YceJVn/UyqDaJ
	P/MnLrfuGiP88TqOeqRGuh3H3Lk5cxn5kRN1rXMUiQhu5Yx45Y9o32x6AGbj2QvzYYgU2CvCixns8
	kXURWt7tOU4L7IhuU2TWSR5Zw7DZvzW4npNgihyT1uUXkg67K+IpGnQEkDP0tDQXbzFsw9iYls4jx
	Ia1saaVA2nRYEts/be7F9s1GQzonXWBMLyVtgUmFVPtORzBU3UaNxcNqwZMKHm7t+lFrLqgXV+Qjc
	RBHXJ+3SGM34TsMovufJYY4cMFOQZiR+EzDIhLn93/t9iP1wM5EprqKMqVJ7XWIjJ7VGGlR03Vr9S
	aI1iwt2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKVA-00000002sCl-1lHw;
	Sat, 12 Dec 2026 10:38:52 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKV5-00000002s7c-3Vsk
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:38:51 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso15230755e9.1
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071926; x=1797676726; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=EZ17ZojXdV+Iqua7ziP2TYqrh3WeUBXP2AaKuYtulgEnIsr/pMBlSExq9cmLkYXNUC
         I6jN2hRewgtZH8BD/ypXK29Hrpt2k20SQBTISi0ir//2m6LcryglrP4T8PMQ9AlR9Mw/
         fwogCSrz8WuSxi+pe6qY6UuZ2OEjUvgI0mYF7AvcBdl4Y+xvgDxLV0063S9K3TIjD26a
         Ne7FZOOdA2bBnCh7orx9hePT7gYt82m5H3G1BfBKpYl5fi5QJ3YfacSUiugsz3v1LRKJ
         CY4urLpuIhWG8vGJrhj0yHUCK/ueMwGGLB3P9NOiSlE8AcGyRjnaaSAIPqpz/kE6fNd+
         gw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071926; x=1797676726;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=JR4YjBuBVjrCR3PQixKOsGpXGG3PFVLZLXugE9qUgerGoa6rrKBoWvDzPRrXX3pKSJ
         virzuJb3iSgUbgpqMqy7aHXv6yjQQhGAAwQOft2VGU0esYLsoKwvZd6BQZ+7kztBu3rz
         +luq8e8kjl2vU6xr3a8hPABUSC5ANUZvLx+Wlob4d2VRrak3tQzTdpe2l+FK4a7HzTRM
         D89FefMADKJfPqOdSDbq53YgsaUhqAMl5IcCr7LbQR7TVtjEznAPIV1TcYIPOflBg0b/
         CX2OJukc7Q1eDeda1h2XZsIew6+mQVi5Ady0DjYHrAkOw1edYEK15ZPtZiobXeGMlFfC
         1xkg==
X-Forwarded-Encrypted: i=1; AL+hErEozRN41U5Rtr7CIsOjGcYVM3Bl2JqOtOyHBpmC+zvQcEYg5Ysa0kQHHPxJjJq53KHh33kZ1Yw+3DI=@lists.infradead.org
X-Gm-Message-State: APuU4Z8J7ialD2Cy4WJF7pn6gn78p/Rz9KikuqHtH3VP2WWBUpw9qlSt
	YInz0pm4Wx66PONedjV/o1WZ9kS5n9mzfNMkWG0NzxR2AkCvTyaIljwa4JYyUorTFTE=
X-Gm-Gg: AZFdTZc9gx1uKe+VCRKagSTutKRMr/0AzCUXYHca+sHcASWo2opiSpy2IyYByYvoLZG
	XTUHGnJCbq+fhqBc5Ruwnx5Y+zBgJAeVxP2ffVaO+gO2eGlchJDCT4rNqnHZ7GSTKQwGUrEJMtm
	3pSQRiXoe47WZs1BCHsLLPehT5olFNmaCW3miwekqoip8QpgLNh/wAoSExzG6+ocpGHlWltxtyM
	+sOrnJd3r52v3UvaWGGKfxoMcelNk6UoL6t8x2Z+zckR709STpACX5zy9pXpNv/wvmWKMq8J02Q
	SCf+yPyZWqYVPpPWaXbkLhx1k7Sb/nScU+t5LLYSoY1X+G/jgjgrBE/BWgMKpk/9hmG2fwcAyLl
	qkU39aA3ybwo8mRKtHQKk+fszx93jvGRK9q84bBCQlrVGAViq42MnMoSteJ+kOT9TSCs4U9FpWb
	DsBIR4o5r0rUq1vrsoa9pKmQBNH+J1S0xYxXw2OLrPErQhDBdsdlm1cdh159AKl1Cgfw1+8prZT
	IMpV0yw1ozjur7LR+ZF2O5Pa9p2m2U9NbTbEcobf6Xh+77HTECBmt0WHqDfJrCggpAaIBc6c2t0
	FzlqtA+gjm8u5RafmI95stdy2+Lj4XMbVJmGU/eF+nhvBX5BnItoIU0jFxkigQjUn0JfGmE/Lvv
	N6GRBI7578Jh3dr5zMFsuIP7CkPVlUw==
X-Received: by 2002:a05:600c:620f:b0:4bc:26be:ea23 with SMTP id 5b1f17b1804b1-4bc368cb117mr13065495e9.24.1797071925808;
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm31973415e9.9.2026.12.12.02.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <a70cbc48-46e5-4211-8e29-c7dfa6724c51@linaro.org>
Date: Sat, 12 Dec 2026 11:38:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB
 ports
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
 <20261212103055.170862-7-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-7-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023847_999514_23673B52 
X-CRM114-Status: GOOD (  16.11  )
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
> None of the USB ports of the Khadas VIM4 work. The USB controllers are
> not enabled on this board, and the switch that feeds 5V to the two
> type-A sockets is never turned on, so a plugged device gets no power.
> 
> The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
> and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
> be a device, which is not supported yet. The board takes its power from
> that port and does not supply 5V on it, so a device there needs a
> powered hub.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf..31868a1b4d4f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {
>   	clock-names = "xtal", "pclk", "baud";
>   };
>   
> +&usb0 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb1 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb2_phy0 {
> +	phy-supply = <&vcc5v0_usb>;
> +};
> +
>   &vpu_thermal {
>   	trips {
>   		vpu_active: vpu-active {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
