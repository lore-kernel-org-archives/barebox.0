Delivery-date: Mon, 07 Dec 2026 13:07:35 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVH-007I9q-1E
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 882882024B9
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:34 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UJfLoxrO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XD02qYC8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645254;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=X6//MtFF2lEqzw+3jZHC3DrCBT0o3B6nbZ6gGvWu/10=;
	b=ebAeJF8smA+8PrFOcIHE0ntSx0YEfxw1UjDMSu9BvR8AOX/ZMvoB2sP8iRw869oGW6J+vd
	32TzTB30ZhGEgN1rtmb9HojvOI894plEpw2QAysrL/fTtPSHmpR6XSyxq68F/JoM+AOE5C
	MQV953DYNAMpGUjYT5X19Mk4Rg4f2nOYDtNQE/rf26CTk0y4tnglvQdpgLA3NBlK7xeggm
	/lBllkTC6/wf7+bNaKIzW9JEItQuCkOiyRYjLK1V0zq7MH0uQd8cNElUbvh2KjHFAGuJOQ
	O6RF2LPcEBBVXBWj6TCtgB2qdyfe4so4VhUdb9gP7CKO6WHvrXDSS1F/qeG0ig==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645254; a=rsa-sha256;
	cv=none;
	b=T1Fxiy6zurgfsttF6tCU8FfitRrBA/KKRUe9rVt8S22Ic5Jp9kQjd59DU3Er3AUlmULgUw
	IpWuCVgkPYxrbBY6NP3IybCn2+HJjkmKu53Cyv9h1ciO+9dU7lJrTrTJ9zGvOTu7WJHoNR
	m65WzmULfCsmIocJuIin51WA2ihYQwiIJBAGYliUliq68xFK4NXOtUZTY6lMJmPkNwDAsX
	Md7LXKaMikI/y01hebRuE7el+xYn1gODQFK/Lk9+7+eTW/W8yeOtzbX/vrSqPSU1yuUxaV
	I3fsbijP/w9JO2qMKHw5x5s4unK3X2qn7Vwv9Q7OCYxilxUzaEn4Ob8aOkTqpg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=UJfLoxrO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XD02qYC8;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X6//MtFF2lEqzw+3jZHC3DrCBT0o3B6nbZ6gGvWu/10=; b=UJfLoxrOtZV4Vd
	1We1tx54+x6F861Zk98cW071VcQ4yGDgBZwf0Dlicc8xl2xX4jaxkeCB13VJHemlcLNgvZ0KubP2i
	eEUaypUafrF/PrFk9oz4aJcUWJan/FSgj7zeTILmwJJWcY4505OJRg6YvYuvU1//X86JCXPL6Favk
	q96z2iaYlDbdDeU4INLuM3zXx1cOMyfGT5axyOmYYkoyR9WdR54UsZRL88uhAAhNF7K6cGCCdEJrC
	eEEF3Btdoc1jtLwgRVtojc9y3YAzvEweqsmp0cU2ew7tNw6W3+hk0KPI74vZVGhAJlu22Gpki4444
	mmPV9rByiJysdb2/iNXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQi-00000005Vh3-1pPm;
	Mon, 07 Dec 2026 12:02:52 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQe-00000005VXu-2ecL
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:50 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-491971ac844so2877867f8f.2
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644967; x=1797249767; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6//MtFF2lEqzw+3jZHC3DrCBT0o3B6nbZ6gGvWu/10=;
        b=XD02qYC8UHn4TXcAYmyLIYxDxbwQF9pOzkOLn/p5uh3q0HUqioAXgfsGy0xSX384hU
         T+wi8GaLYeEc13EJxt19bS/wggun0nMEPALwQmUAUg9QWIi8xAo7/ofRHw9c7FXAfo13
         o4xZsId5CqaS2KFF+MWpNg1XD/kqnFja9Byw9HHzaBa677bAKOXmB996opn2cvDjc+ej
         5zqF/yQ/x5nRSSDIcYvwMU45mPZfumKUVKVNYKwcn4MPwkUf3K89RUy9Rgg9Hss7ExvP
         bVY8eKSQhgQZUmf47tL0QP45lLAocPHlYyXvgbxHhyRtkoRiy8FAO5bY/nNwWcA20kW4
         /ViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644967; x=1797249767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6//MtFF2lEqzw+3jZHC3DrCBT0o3B6nbZ6gGvWu/10=;
        b=gUWshfFKaAzAEOZpatRgSLurWGUCDzB2ieKB9FOswlCCN/l/rcAFmAtdXEJHQerTgS
         NETX9yqZLAyTbyENi2XZSKEFFiwLxadidj/XGbyPWyjsxSQRtfwfqYBllV7jQAf0EYVt
         kOr+nujIGKpzIQmjTz16eer4DHsO6z27QqPR56xfDEG1/SHdFUsbNyy48J+KMJdC1/x3
         qdHBOmt+AwjwTtKo6qBwDEvPanZel2SF77PyKJA+snEL9aq+bOsMGGnwHgT1uSDjeB0/
         OHgq0DzqR6BMIApLKnJFcr14iItjB58OUYtnL/7DFyNC9+6wsB2dtopigKRd6b3qxJ+j
         ZU7A==
X-Gm-Message-State: AB4q+uHdUlNRy3BN+LxrDp+Bf9QBRebLNX+na2FZk/R4ZQto+Hnn38vK
	4LwTW9o1TjX+y3p2BlXLQ5LoABvKDnkAtsTBRZZEQJM/S/JIqN2+wlPyet+hNlNo
X-Gm-Gg: AZFdTZcTFv9h6NicgGTgSH57nlt8SW9cHvMyzUbfqM05aTn0we30OMzKQQIXij6oqgS
	a6yGjjEHCHPMMtgJlGmZ/zbEvw7tx+5dN8LIVhTkHogLNfObAY0DtgzbAo5f2xn2nBtNuvtfLgT
	cqAfluQ/jrCdBFLxNmoywu25oP0Xa3GWSfFDpRSv+E8XWI9iJEUDrxEvYFN0axvVskFAce7cEhD
	i6FxB1v5UnqRUMeJPwaFeIPxg9YaHSinqCv5klZN14jXulcYvoh1hkSnLSqvYtmPrmzJhLcqum7
	cUb4rYQJlneimXWHBwpfhTjmA04ulOdK05GNteXjy8jhO0gOgM1lCTwSoPJNmi2HSVWxqqyneTK
	YKaf8cGT3ey8Dit1S1Qy4+lInHklabSzKtbQymfBGLaq1dBAp27VejKhU+IhXrH3VcmsPY/9/85
	aM3xHpc7ZWm0hU8mB+4ssJMVC+GwdYs9hgJWjf7x+4b/HgITBlq1rR+qD5bT4dC7MfY629NgNFH
	55gOEDDsoFaGA6yJIFYHrM2l3/iWeTgfPtJyNYVPv4nvKDOyY0h6PXc60suG/lyQ9wExGBj6rRs
	m0qD3M2F8rp9RnA2aXxb7cJ0H6vS13iJAw==
X-Received: by 2002:a05:6000:25c6:b0:48d:f488:f32a with SMTP id ffacd0b85a97d-4d1ecde31dfmr20490517f8f.56.1796644966486;
        Mon, 07 Dec 2026 04:02:46 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:45 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 29/30] usb: gadget: provide a stub for usbgadget_autostart()
Date: Mon,  7 Dec 2026 15:02:04 +0300
Message-ID: <20261207120205.1383217-30-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040248_720506_64E2142A 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  usbgadget_autostart() is only built with CONFIG_USB_GADGET,
    but board code calls it unconditionally. The QNAP TS-433 board does so from
    its probe and does not select USB_GADGET, so the link fails with 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:433 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::433:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 882882024B9
X-Rspamd-Server: mx1
X-Stat-Signature: 8s3jhu36oyrumsjf47hyp7gsimuhb8qt

usbgadget_autostart() is only built with CONFIG_USB_GADGET, but board
code calls it unconditionally. The QNAP TS-433 board does so from its
probe and does not select USB_GADGET, so the link fails with

  ld.lld: error: undefined symbol: usbgadget_autostart

when the board is enabled in a configuration that leaves the gadget
stack off. Add the stub next to the prototype, matching what
include/console.h and include/xfuncs.h do for their optional helpers.

Fixes: 352a851259fc ("usbgadget: autostart: add usbgadget_autostart() for board code")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/usb/gadget-multi.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/usb/gadget-multi.h b/include/linux/usb/gadget-multi.h
index be36e1cbdc..8fbacb4988 100644
--- a/include/linux/usb/gadget-multi.h
+++ b/include/linux/usb/gadget-multi.h
@@ -41,6 +41,10 @@ struct f_multi_opts *usbgadget_prepare(const struct usbgadget_funcs *funcs);
 int usbgadget_register(struct f_multi_opts *opts);
 int usbgadget_prepare_register(const struct usbgadget_funcs *funcs);
 
+#if IS_ENABLED(CONFIG_USB_GADGET)
 void usbgadget_autostart(bool enable);
+#else
+static inline void usbgadget_autostart(bool enable) {}
+#endif
 
 #endif /* __USB_GADGET_MULTI_H */
-- 
2.54.0



