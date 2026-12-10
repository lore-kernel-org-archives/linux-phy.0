Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8C2606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ALgLXtig;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/n5dVxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TdI5fTqm62YLH+Q87yT8q6L+IvSTcqh/jtjbkYnvkEU=; b=ALgLXtig/Dnf9Xs4h5HrAEaV1D
	sdshaR5Lp7rXyWfTmB5cw1jpDAALHCi3oT492zoTRpubQdvW37st8MPO6/dCsAEzAYEVgB7CSDg4o
	wxSfTDnWc0KJyWkuEpyaDopjlv46+hEXvu2xnZnRQ0tCnx0NLPGCllK8Jo62jYiFl4jXFMxYs0XWD
	okMVkSOtWV2SUfqdws+RgWr4lzuGgz8FAInPp5V4N40P6R5Xa0yi/MYmGTyfL+y92EiGIIJy1Zxs7
	lUTfZy49c7zlBxoUUInMYmNWu7N47uM1Lhd55lvXSgT1FmEZ1fX7+DAP8FOr4umBQue0SOSNXaTol
	OKUihAng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc0j-0000000Eg4c-2DlL;
	Thu, 10 Dec 2026 11:08:29 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc0b-0000000Eftl-3yTx
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:08:27 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1592857c88.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 03:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900900; x=1797505700; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=i/n5dVxhe4P3rFviZUxuF/IUAhQFzGQh93DA6ENg8aebKJnBYIcwb9GRSWIP0jczmJ
         k/Ch2YEOUip5ZDb971YawhMwv7LZvn96SCXkxEWQQsxMIXbyNgVs/rpciIZOLYDDRiXa
         cReF7lMue90M6mQeWryt0D5tD3qMY6k5CA56DJEq4EZjDsxpEWrDsjdGnj6+GCm/4Q/B
         UyJbHjz8iFW+jViSgxvsBGY2UMm/MUVkEKBE2jXAXfbR3XW7oFlaTELbX5PA+cmHJ0bm
         lApJW1nAMSAMeYS3qatwEFUhXLC0lq1hfK2171iXiTPpa7P1/wMmdhjnlw5sbQgiQpq1
         dsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900900; x=1797505700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=nN/jE1cGak38O+xP7svLWkl9cG4SQDqsabsrae8t56CEWnR5JF6OUZ9HEvne3dbKj1
         b/fyB4yxEkkwUjSw8QprF2XdFa8f1lxPsmh0MwYcD7LNhCQAAQ7r89TnzgXp1VteUAhM
         EPahN34YSnlhVrwoI6CawDk5M5vg9eR2xgpN4NLw7VBJFuS8mybYluIG6Q15AUeZLsR3
         nYKrB6o3TNYlyteYiTDMMBso6je06ozrC8NCqijeSajvatIlJISFbSt85V4MmS+pOFd8
         Tpmvd430eMlZpHjo3UOyVl6iAiO6+UPB4c3iN19DIeoKaZgAV2w3Z3jpxcYuXWYvdpKt
         VtEg==
X-Forwarded-Encrypted: i=1; AL+hErGJDV84a8FWHI01Bnjd0XUUUvBBgD7txDHLxInO3B0GxSQ9Xnotgtp8pB6qjE0OzScUPavlOlIzl9s=@lists.infradead.org
X-Gm-Message-State: APuU4Z8pGjJwylmBCEWk1LlJczW5lBq4CDzplEo4n3TLxiZuvyNERW4R
	YcqrR5iyHX+g43BkXhBeCscXVZfDfbr/ZbSZmLT/FQ+EqiRFsS87tSFz
X-Gm-Gg: AZFdTZcxL70BuEujmMYln7Y79f91aWbgOWMdOE9KRap1IztI1xG9LZqgwb4FhF4OfSa
	s7qfA+x0mfT6tQ+94Y3kh49Dp8CbpQTgxDdKaEqbD37wV7J3iFWXAuZIEg+lZtTyvCveldHPdmF
	lePpsSmBtqeQjjyrzMf+dyjiD/5ipoSv8UDWdXo1TXXW3bJnNLHCZQ4E5oXHoRepYnBC4joiCkV
	EZgx8avtjzqQa5GcaC4f1cEMVLD+BUUeRZk4ygSdx0unaXAKA0gceI/D0qX9QUzJmC46F0b9uWT
	dgZPPVpynoanewQOtxi/tJcpTIkyIlSovJ9GjJD/GB/Mp1MH6en9gguVYy659ejS6V0cQsMKuAc
	+owjB5FeQJIAqvJtxyglGNyre5YOf83ewpT8RHRuOKC6DshFVJ0njjxkBYnfTKd6ZbOV5Mwokpw
	ChmJ4sSoPRouzd7G0iFL3qVLQwF6jpDQ7vPcj0GQQ2Wa07grgQCvD/3WCYkp4jMn8pVEPP0xjyM
	ce+fH7w4A3kjaIqcKUisWpqpmyLeiDJvAhwHdX7xQ2/rdAuTQpvlABlznyO0/Ka66pjHR7InaRM
	FwaIbZ7+cccTlQKXOJovrzwH4HyDlPwnqhdiVEQi0aRTlQIX2xEo63mvwUZyTwgCAvxLnrjAERZ
	PZZgnKKJwF+Ekq594pzmv54KDPyzfbQcpzBszOryY+0uh+E6f
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr4965925c88.39.1796900900445;
        Thu, 10 Dec 2026 03:08:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm16197035c88.12.2026.12.10.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:08:19 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:07:57 -0300
Message-ID: <20261210110758.24517-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com> <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com> <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_030822_192789_88A7EC55 
X-CRM114-Status: UNSURE (   5.91  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> So are they compatible or not? Does the device work correctly, when
> bound by d1 fallback compatible?

Not reliably. I originally kept the D1 fallback because the A733
shares its register layout and basic PHY configuration.

On closer review, the intermittent USB1 enumeration failures with
the D1 SIDDQ/reset ordering and the need for the OTG bus clock on
PHY0 make the fallback unjustified.

I've prepared v4 without it and will coordinate the DTSI change
with Alastair.

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
