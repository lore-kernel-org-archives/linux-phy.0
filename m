Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9091B606A69A
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 08:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3cOhUn4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nrPbK5/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OezSdziyGPEky80p4SwoPMDkGYg5kuHGlsz9+UTG8J4=; b=B3cOhUn4jAr8QbjYDUl/g3Lq1U
	tSHi7tNUDAkPqwPkz/C9BA5a9v2P5shr6biSVjSrAE479JD16i3tVPb5Z9ngbSGXZR4dSCTnLSLsy
	ITkyi04KyC7TCm5EudxqRtYHQvyR6HUWQxHXD+5kn7hJdfmJwnJAJTteAr4qsYtijqFaHgjuHuTo4
	oIv1oAojTcQCqP+kmY0doPTSrGEwsGtMA/fqM4wBVXg57g+MnHQOWAfb+I3ihB/NRwCFrsahvojMB
	zDsFPBM//jdMjg8Ajqe4RD4+3GZFnD2xudPC84q1MENoX6KpJcPKnpwyVU8YIWgtQb+66/5Wor/KI
	pzOm/iyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7A2-0000000G7eL-0bbZ;
	Thu, 17 Dec 2026 08:48:26 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe79z-0000000G7cl-2q1r
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 08:48:25 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-49412eb1474so273942f8f.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 00:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497302; x=1798102102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=nrPbK5/17WsiK6Dh2sR3cF4nE4AQUAqXfq71lv+L1gEAljP2mgovhD0wNC5+kt9zsz
         RpHCLYap8CuZ/GiDAhtS+YYupSsCQXHBgSDtYba7VVYufVgKN/WDEYjkVFMbdC0posFp
         GCbVjxJUnB0eHtgCKt4r82uFXqGerwt4+f1ygSwVYXZqUShV42xYP5NmbShuQis5n3hB
         Y3wnMBHJzJpLK+K8tlNtsHcgO1K3ag/BnhAvMqqxS2zvZIVu9cWOT3FlM193Er34fp+q
         xzXcWBPOOgXahGa+r3MqYB0R7ONZg3m/4CVi2IVbhE0476hZpIkRQUd4hIYp6KUFr7sQ
         xYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497302; x=1798102102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=SxHSZBGlrpJg3Mus6j7hZkEcmGvuNPtRz8ImjsdeIOYvq7tyBe/OJSNPtLgi87MeVx
         vgnHhb75HhViv8XJLohDHlQOQ7naj5DGuEXK2Th5to2TvwmF0VwTvp+ENngt653s1HCM
         4gwmw4Y4CcgDr9TP7LaCw97cf0CLkaVmf/AWjkKu7ZsdjeLuL3ZRoz5Gm2fTKtPCM6pa
         aM99v44EBZCaYxtZyWgukjY0Co8/3I9s+7g9Bj5EdcyFy8NjX9on/S0SOKLIt1Hm68se
         uM0354aopHBOcFd/o9c0VXKW+suG69R7w9lQV4leG0AQwr7kn1dnVr9YUoUAsJ63VYJn
         1EXA==
X-Forwarded-Encrypted: i=1; AL+hErGek8yeWivvcx0HH7iA94WLZVeI4dPjWGHctzLCHKGcW8zArk+pdci6G7B2ZyCFD99TRsxMhjtOZpI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEHJjOr6L/nizYKQHjpDLniSKvaV32eVxLO92mixefsu2YVeBnE
	yEXtVo7uI/oZZVaB3qtMflnCADxffr5ob4RLoISz3GJvOtgg3ITpS6qMmMC29O4HN4A=
X-Gm-Gg: AZFdTZccIKEI3nM9PPSPWZERhFa6J9gz0pXS98dCmEJ+RKUiqKK+I0nOuxqA/0csDvi
	vwAn5NSccONJ+j+aYN4fuC8hQvw5F3KOeKObKqwN74VnBnubTURyZ3oLXqtEO71IfmLI3sfL7wm
	k2idX/BjREQxiCbM6FXDVj2xXmDXOQkTjnNBTleIsq8xCG+wYNw6WRSPTYO5/l8W6uGfe4U8Efi
	aQ/8RBctIZWgDTR7bof241nGXOTdcCoHXsHOKvpWGvjt/3+l/8K2jiL8G7nMvfrIP+/wTnyHXD1
	n5N0sWq6an1N7Mo3MasJ9u1fkixvUbFGQS/81wNEaZaU+eafY+4jABCEqLShZJYNfass9bHVs2G
	FLzwTpVDueIAdez709KAwoet/NlEb55dKIMNaMT/ukxJs7G3M7gwtQDj1QKJMB72PkvFdsdsh1I
	Vkl7vtzWo8IGs51U9w+p/HEqAp8dt02YvP9J9ZwNpZ1RnDga079rcZW53OGF6Xe/LDm1Cuzp4Nr
	2GY+M1ksaC2XPtu+NV3WTTRIuttP1G6s+/FrnvlkqHz0tEu/4yA3Qq3ejTkMt4aNxGety7G2D5p
	DKgpRW5DcxC0EPl/qi/y3eiLFAsDS62i7JxNmHjsdxeUSPP6pr0njNo4Qp65kFamnX2BW8QKv4g
	vJEJbBapRxE+r8v7jxqouju5N0t183A==
X-Received: by 2002:a5d:6f01:0:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ec1cdfaac6mr1738184f8f.26.1797497301728;
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11091815f8f.9.2026.12.17.00.48.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Message-ID: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Date: Thu, 17 Dec 2026 09:48:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Lucas Tanure <tanure@linux.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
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
In-Reply-To: <20261216154650.1406363-1-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004823_734516_D1054EE9 
X-CRM114-Status: GOOD (  23.71  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 16:46, Lucas Tanure wrote:
> Hi Neil,
> 
> On 12/14/26 09:51, Neil Armstrong wrote:
>> It would be better to reuse the current drm/meson by making it more
>> modular, try to move the current GX/G12 code into callbacks and implement
>> the T7 with this.
> 
> OK, I will do that. I compared the registers: of the 81 VPU registers in
> the T7 driver that meson_registers.h also defines, 79 have the same
> address as on G12A. Only the two OSD scaler control registers moved. So
> most of the T7 VPU code is already in drm/meson, and the T7 part becomes
> small: the encoder routing through the secure monitor, the per-OSD
> colour matrix, the OSD blend and scaler setup, and the video clocks
> through CCF.
> 
> My plan:
> 1. A refactor with no functional change: a per-SoC ops structure in the
>     match data replaces the meson_vpu_is_compatible() checks in the
>     plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
>     (G12B). I have no GX board, so I would need help to test GXBB, GXL
>     and GXM.
> 2. T7 VPU support as one more set of callbacks.

Great plan

> 
> I would base this on Ronald's CCF series, because it also changes
> meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
> should I wait until it is merged?

Sync with Ronald, it's fine to rebase on pending patches

> 
>> Separate nodes, as today for GX/G12.
> 
> OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
> (DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
> node. The HDMI PLL and video clock setup stays on the VPU side, as
> meson_encoder_hdmi does today.
> 
> Other changes for the next version:
> - The T7 HDMI TX PHY has its own register block in the analog control
>    area, accessed by MMIO, so I would keep it as a separate PHY driver.
>    If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
>    series lands, I can move it there.

OK for a separate phy if it doesn't duplicate too much code

> - The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
>    their own series. My vid-pll-div patch does the same as Ronald's
>    03/18, so I drop it and use his.
> - The cursor plane comes later, as a separate patch.

I merged a patchset adding OSD2 for G12 on drm-misc-nect which can be used as cursor plane,
base your code on this tree.

Neil

> 
> Thanks,
> Lucas


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
