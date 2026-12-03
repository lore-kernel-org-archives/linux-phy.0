Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1069A606A687
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 18:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=trlFvum/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ft7s/o96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gZCEeFrAjtNQ2VD5Frz1GKE4vX3wMFDRbvYYVSFe+QA=; b=trlFvum/87E6w1V3/YaO7K1L4J
	ZfsVZaOp1QdwuCyRSYuWdVs+ccRapoMnSpRylxzU4L+2R+uGwnPmPQ3W1vWKIJ8gB282R8PwJE8xU
	XtH5SMtUBI569qK9P2HE8d+gaSqrqz082BQsZvZrwzcidw8uFdEHa0Cr0/JdIfr4blCdf9KzNiTfH
	kwmlPQsgkIG+2wbICIh9CCUBaFI5SbGKpLrHTjnhqqpcEvUKtBPw5up4iE+k5d9kTTB9K4xs7ysGK
	a5j6JnhSUWLR6Ff35ckPmI9hZM5V+3gSReKoLjLcfPaSR5Vhb7cvdu5eGrdcOJzRYbRUwglZhgd2r
	eAnp0DNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBry-0000000FdSv-2xtp;
	Thu, 03 Dec 2026 18:49:26 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBrw-0000000FdQj-0tcM
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 18:49:25 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so164747f8f.3
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796323762; x=1796928562; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=Ft7s/o96oXBhTqAmRByDqwHXz+1Wl57iTQm37kt3GhoXJeFG5MmyUjuaFsGztoiROo
         URWJEVH98ts5fIFdC8FXnm6cqna/+91Pwb/o6kLXlkAeM3eFp0IpzG4t7vty7zvK8OZ1
         vAX0Jzkm4mwdWjVZXxacJcLusLitgfR9Ba7LkB+l6/ustz/fRLqVqFpVx6i3hW6jC9Id
         2a6H6t5IcjvHES6zMu/0r37Vl4q9wzxjJiJEe2lJ8UTn7QZ98QlqxihTAoab81DwETsh
         LzfXnCfFoKYWX8f9K7GECXsj3KV8Tkj0v6YiPYbA2Wgpr6Xf2XzUEmAqYHR3xhTCNvwB
         OEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323762; x=1796928562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=016GLCsMdD3tVQAXyjUdr4Npa0SFc02ZWJY4QOLnJRpqJ/7Yj9CpnEo9+DGDJUv9qX
         YYnfK6HVghNcvT/CP9EAqK0gmWj0+cynDIy+4aroIObB6i4eh1SsI1DkiQGmMSniVaRV
         HkyMhmp9juGj6mzHE9bimXEiH4uXoaALgRXbajKKXgRTAiX29j2xLiH8qlKnoM35K7iL
         8VMFj68PN1pG+LvNQfujp4VLp7Wx+OLNExehm/Guy6gFscYA4DXoDQp51a/x7VRn93fG
         Dx4DpFDugxjuGezzudzjiel9szB6dx7XvnVNp999KrAOWNOfLyWMeQLNV2Tc5k9h/8RA
         VYew==
X-Forwarded-Encrypted: i=1; AL+hErF2vB2quJKeNZiCP8X0YxzNDTQ9yFPaVePPKQPBVfU4AgNh7UtMq53JIIt2k4+ipj4HTKrXQyrB89s=@lists.infradead.org
X-Gm-Message-State: APuU4Z+VLyA21mu8a/3ynVNw968qAAVfK01yRT4ghTGNzP4uorPyMOLD
	+uz86BCXgkDadxd0Gd5NfUMijupMSt5gnVMyFv6Yc2esfUskbkDZigSex2PetLcC5vk=
X-Gm-Gg: AZFdTZfiXQihj815vdTAT8ptZo/DKVUb0RVJg0IKDPcBhpsF5avxKxzzTiMitSFrmaC
	V0/JMXqa4xeGtDystBuuE8VwdBj6pmmzzODOijkXv6pzroxpi97IvZWzK4fdXKtdamu6oFbn/BM
	kBawRENhqjdPVKVy9hoimRwbxzRmbMluQSTkVLGnzChLZ1xPLc5Tmovy/33fTltJU/47rHFJKJu
	VXq7iE0USZ/0xaKE4KKrvn6yZ19XNky83ldkijwce1DxfVXiuVese9u9i8Ge/Dxnr2dQ49d+UMP
	KtufqClnadq2ygIIWnSeCEr8s+/aeBft6AYSo7mQdJki/qMamMchMyHhGlarU4kPAJPgnOGPZ38
	0mbSs3My9dVWnjh9+i7XExbDqIxZ7gPLQ9pjOd/FkZWIz25enH5FeMJqIBmKWZhfAj/1Sm6LhVo
	5siO6uGrxaJ70Y5/Qt4eocCNafUqN2iAFAMtT44aDDKQhsJN4QK2xbeD1v/S+OBcsvLz3PJ58kI
	3dsFBuISqgqEXdVfzIh5jflKjz+WSxYF0p4k7lANWibPEd6co1aNmEWmg/KtnnY2tjCEnUtnztQ
	NtcO4DLSLs/dT05pPBIRBR0Sz9jsoC9QryGHikb0GoZtYAHso2021+bi8Wyn5Zd5jBa+nDpJxD/
	dFKiV00aV
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr56552185f8f.34.1796323761998;
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm800452f8f.56.2026.12.03.10.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Message-ID: <6ffb6ebb-dd57-4ff1-bb02-f4ac2ea08878@linaro.org>
Date: Thu, 3 Dec 2026 19:49:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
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
In-Reply-To: <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_104924_299920_7FB1E3D2 
X-CRM114-Status: GOOD (  14.57  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:25, Krzysztof Kozlowski wrote:
> On Tue, Dec 01, 2026 at 09:12:50PM +0100, Ronald Claveau wrote:
>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>> through registers of the HHI system controller and has no resources of
>> its own. Instead of describing it as a child node, let the HHI system
>> controller act as the PHY provider, so that the HDMI TX controller can
>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>
>> Add the "#phy-cells" property (const 0) and forbid it for the other
>> system controller variants. Add it to the example.
>>
>> The HDMI TX PHY registers differ between SoC families, so the driver
>> needs to know which family it is running on. Add SoC-specific
>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>>   1 file changed, 17 insertions(+)
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

I disagree, this is messed-up, you can have the top HHI exposing the HDMI
phy and have a subnode for the DSI PHY, and there's a CSI PHY which is also
present in this pile of registers.

So either we move to `#phy-cells = <1>` and a single driver can register all the
PHYs and we also register the DSI phy to the subnode and mark it as deprecated,
or we add the HDMI phy as subnode like the DSI phy.

Neil

> 
> Best regards,
> Krzysztof


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
