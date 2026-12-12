Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98420606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zKmm+32;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VWxwbeiX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zjGWySGp/G/IN3pSo43fzTft/ci85IUzGe+cirSPfpg=; b=4zKmm+32pqcHhu9kruooRI2F92
	+cdk4hqKaFk0MzdEWSBqAFb7CLXqs4XFz/5BW1u7pFvHBuG9O+vsXfXxRZJdK4vD2NXgoFoqPckkm
	Y+lRw/CMXt138OAccbs7PTplGxS7fgQgDbP2xDLVSFQuRnrgPGCsPvOwmPb76Q5dydK718pPFpCA9
	rTr/pW0MtazBBkNy+/Gt6jYemXEOTcBv6R9NQ/RH2LfhhgMiLzVsraIJaJDeVfbr4+QindNaPj4JR
	6J83HTSsRcVRFKx2y/hFftQix+Z7WVFZmrAAYGjCxlyGrc19URaXfvtqohEMwXxF4vs2XBOVCHY1v
	lFpn613g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKWD-00000002skf-0dRP;
	Sat, 12 Dec 2026 10:39:57 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKW3-00000002sgi-1fSC
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:39:55 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1211044f8f.0
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071986; x=1797676786; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=VWxwbeiXMyw0dpvdNMmQfHz+tKpgBvwLjPNXKBfYpw76sw2ZKxs9gOOQng0iIFJx8l
         ewnio7RjG9IKUZjMHAaCirfN9pl+Rl4qnYybqdU6STsN85RYLs+rnKZUaap4L/i8xJed
         3KZBL+huavd630gHPb8g1cj6drG8j+ZgSzDuR+NoYzmj2Wm8yZRVeW0CRktKvCVzZ/JR
         whqFJMZeMSsLnDJDqIk2oUTFnZWiUePRFpSfmpBaUoExfmcS3BTkhcIKDId/cZVwjSZB
         KgvVr/bTSGKUHzl+EoOAhsxpRITH3619/S5YMemhb08TeKZjVmVDhW8TZDNX24n4IkS0
         Ihuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071986; x=1797676786;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=2JmGkHAj1jWz58jqNY/nt3/uB9avj/TUi1AI8ZNDxNA1irqtpWMXa1PB9rD9nNc8ZK
         0sZj1joKH38EQGU3hT9MmjLfDXyp+06OIqVfT7lzoqmFYveyKYK53CoR5zImao1x7J3Y
         PXm6/yi9f5OD+GGYKyx7LSDobhydNApDLjxdSFU+e+5ajlb54+5Ylm32h/emyotx0mEB
         OJpK4NPsMT4DGKoy+Dm2K94wJelnQs20ELaPRQ6Hjf3YBG8nT62iYCstisd/DAcF83V0
         ur2j/Meq/KDjmiXFBCNHBgpavSrsN+dsY2NazK56GmN726jSrBBGEXrKrtvfzmNKuV86
         sqlw==
X-Forwarded-Encrypted: i=1; AL+hErGB1VPXGP4yLcS8eJV+QSmw3Ym0ccv92lMLCrUUQPUEV2LZ3LY+rox/3oXR0zLv0J4221UtqX/VCME=@lists.infradead.org
X-Gm-Message-State: AB4q+uGGHeGuL2NaGHfdX+X/Bp8cglt1ZlMH4TmXI/z1Fu0QMA22HynC
	4tMy+30a04V1/uABcOowTMYytuTt+IPxdAmz/6RRpJ/BOY7952nh15Ahyly0IvkwC+4=
X-Gm-Gg: AZFdTZctj161+kYJw3X9C2CCno1NwvhIFK5NUp4pMNY1/SN4T89yaAXqeteMG6BfVvq
	pt6QB9CI9sY+htk3n9Cp0nJkB8h+OIwDjMGTlZhcZR4IhkbfttxpUFaxYVfKAHEtKOv1035g65q
	UrEZJzYxdN9CXTq5hBMx5SprF9QBR+5S4oDViYIuLHdsibzX4Rj8Z/nd/VFbMEd5vdqG71tk9+m
	6T3mSahlA4jCSulQfIhEsNbcHJ4hcELdlwMxt6NMP2ADKk+VpF6yKoPSxN5jnez9kEjcLhwuM1k
	YU+YNxI9EQ60qXrTP0YEmv9TSv+cvmdZtraidtNi7cCaDeqFXoqECaJytcfev+3ma2pOCfEPitW
	pX71vqd9kuex5S0xBHYc81GRpr8njuIqvVVbIYgAkbJcGP06jjZTVMQE/+1gSSg+oWE3hXnwlsy
	F7tkgs0shUnWrX0W9d173nDdPGmMnBp8y6xofKYkwM6Opi7lS2NedYVpRlpRm3G7SvRv7D/c2mX
	T7FhDI1+l2I2AZ+InlewR++fcHv2wmXvfebIJ5A21y8/6tzRBDTH64A0NjqevMwkjvaY0DoH2gY
	+R3Q+xnnOMlb4xU7jQYrikKv+8vZ9nq3iPah/ubBs52VMtlsMkEr9HsMUuC/NSzhj/cxGC46fV6
	Q8aENPZzPdwjakwjC+wQwlMq1YQPg5Q==
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr2575074f8f.49.1797071985515;
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm11117811f8f.45.2026.12.12.02.39.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Message-ID: <9c62343a-de1a-4aaa-84a6-b9b71da1ae09@linaro.org>
Date: Sat, 12 Dec 2026 11:39:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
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
 <20261212103055.170862-5-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023947_584807_4B0A4BDD 
X-CRM114-Status: GOOD (  15.41  )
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
> The USB controller of the Amlogic T7 reports 64-bit addressing but uses
> only the lower 32 bits of each address. On a board with more than 4GB
> of RAM the command and event rings can be placed above 4GB. The
> controller then reads from the wrong place and never answers. A plugged
> device is not detected, and the only message is "Error while assigning
> device slot ID: Command Aborted".
> 
> Only the host role of the controller is supported.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/usb/host/xhci-plat.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c16..4a5065193e39 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
>   	.quirks = XHCI_RESET_ON_RESUME,
>   };
>   
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
> +	.quirks = XHCI_NO_64BIT_SUPPORT,
> +};
> +
>   static const struct xhci_plat_priv xhci_plat_brcm = {
>   	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
>   };
> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
>   	}, {
>   		.compatible = "brcm,bcm7445-xhci",
>   		.data = &xhci_plat_brcm,
> +	}, {
> +		.compatible = "amlogic,t7-usb",
> +		.data = &xhci_plat_amlogic_t7,
>   	},
>   	{},
>   };

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
